import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sukientotapp/core/utils/import/global.dart';
import 'package:sukientotapp/data/models/partner/show_bill_model.dart';
import 'package:sukientotapp/data/models/partner/show_review_model.dart';
import 'package:sukientotapp/domain/repositories/partner/show_repository.dart';
import 'package:sukientotapp/features/partner/home/controller.dart';
import 'package:sukientotapp/features/partner/new_show/controller.dart';
import 'package:sukientotapp/core/services/handle_notification_tap.dart';
import 'package:sukientotapp/core/utils/app_exceptions.dart';
import 'package:sukientotapp/core/services/system_calendar_service.dart';

class ShowController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final ShowRepository _repository;
  ShowController(this._repository);

  final isLoading = false.obs;
  final isSearching = false.obs;
  final isSyncingCalendar = false.obs;
  final selectedImage = Rxn<XFile>();
  final selectedCompletionImage = Rxn<XFile>();

  final searchController = TextEditingController();

  // ─── Filter State ────────────────────────────────────────────────────────────
  final filterSearch = ''.obs;
  final filterDate = 'all'.obs;
  final filterSort = 'date_asc'.obs;

  bool get isFilterActive =>
      filterSearch.value.isNotEmpty ||
      filterDate.value != 'all' ||
      filterSort.value != 'date_asc';

  // Tab positions. Other screens and notification taps refer to them.
  static const int newTab = 0;
  static const int bookedTab = 1;
  static const int upcomingTab = 2;
  static const int historyTab = 3;
  static const int tabCount = 4;

  /// The server returns accepted and not yet accepted bills in one list, so the
  /// booked and upcoming tabs read it in large pages and split it themselves.
  static const int _confirmedPerPage = 50;
  static const int _minTabItems = 5;

  late TabController tabController;
  final _tabInitialized = List<bool>.filled(tabCount, false);

  // --- New tab (status: pending) ---
  final ScrollController scrollController = ScrollController();
  final newBills = <ShowBill>[].obs;
  final isLoadMore = false.obs;
  int _newPage = 1;
  int _newLastPage = 1;
  int _newGeneration = 0;

  // --- Booked tab (status: confirmed, not yet accepted by the partner) ---
  final ScrollController bookedScrollController = ScrollController();
  final bookedBills = <ShowBill>[].obs;
  final isBookedLoading = false.obs;
  final isBookedLoadMore = false.obs;
  final acceptingBillId = RxnInt();
  int _bookedPage = 1;
  int _bookedLastPage = 1;
  int _bookedGeneration = 0;

  // --- Upcoming tab (status: confirmed, accepted by the partner) ---
  final ScrollController upcomingScrollController = ScrollController();
  final upcomingBills = <ShowBill>[].obs;
  final isUpcomingLoading = false.obs;
  final isUpcomingLoadMore = false.obs;
  int _upcomingPage = 1;
  int _upcomingLastPage = 1;
  int _upcomingGeneration = 0;

  // --- History tab (status: history) ---
  final ScrollController historyScrollController = ScrollController();
  final historyBills = <ShowBill>[].obs;
  final isHistoryLoading = false.obs;
  final isHistoryLoadMore = false.obs;
  int _historyPage = 1;
  int _historyLastPage = 1;
  int _historyGeneration = 0;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabCount, vsync: this);
    tabController.addListener(_onTabChanged);
    _fetchNewBills();
    _tabInitialized[newTab] = true;

    scrollController.addListener(_onScroll);
    bookedScrollController.addListener(_onBookedScroll);
    upcomingScrollController.addListener(_onUpcomingScroll);
    historyScrollController.addListener(_onHistoryScroll);
  }

  void _onTabChanged() {
    if (tabController.indexIsChanging) return;
    final index = tabController.index;
    if (_tabInitialized[index]) return;
    _tabInitialized[index] = true;
    _reloadTab(index);
  }

  void switchTab(int index) {
    tabController.animateTo(index);
  }

  Future<void> refreshData() => refreshTab(tabController.index);

  /// Refetches one tab and counts it as visited, so it is not loaded twice.
  Future<void> refreshTab(int index) {
    _tabInitialized[index] = true;
    return _reloadTab(index);
  }

  Future<void> _reloadTab(int index) => switch (index) {
    newTab => _fetchNewBills(),
    bookedTab => _fetchBookedBills(),
    upcomingTab => _fetchUpcomingBills(),
    _ => _fetchHistoryBills(),
  };

  int _billCount(int index) => switch (index) {
    newTab => newBills.length,
    bookedTab => bookedBills.length,
    upcomingTab => upcomingBills.length,
    _ => historyBills.length,
  };

  // ─── Filter Logic ────────────────────────────────────────────────────────────

  Future<void> applyFilter({
    required String search,
    required String dateFilter,
    required String sort,
  }) async {
    filterSearch.value = search;
    filterDate.value = dateFilter;
    filterSort.value = sort;
    await _reloadLoadedTabs();
  }

  Future<void> clearFilter() async {
    if (!isFilterActive) return;
    filterSearch.value = '';
    filterDate.value = 'all';
    filterSort.value = 'date_asc';
    await _reloadLoadedTabs();
  }

  /// Narrows My Show to the bill a notification is about.
  ///
  /// The list search matches bill codes while push payloads only carry the bill
  /// id, so the code is looked up first when the notification does not name it.
  Future<void> focusBill({int? billId, String? billCode}) async {
    var code = billCode;
    if (code == null && billId != null) {
      try {
        code = await _repository.getBillCode(billId);
      } catch (error) {
        logger.w('[Show] Unable to look up bill $billId: $error');
      }
    }
    if (isClosed) return;

    switchTab(bookedTab);
    if (code == null) {
      await refreshTab(bookedTab);
      return;
    }

    await applyFilter(search: code, dateFilter: 'all', sort: filterSort.value);

    // The bill sits in the first of these tabs that lists it: waiting for the
    // partner to accept, accepted and upcoming, or already finished.
    for (final index in const [bookedTab, upcomingTab, historyTab]) {
      if (isClosed || filterSearch.value != code) return;
      if (!_tabInitialized[index]) await refreshTab(index);
      if (_billCount(index) > 0) {
        switchTab(index);
        return;
      }
    }
  }

  /// Every tab that already holds data must be refetched when the filter changes.
  /// Tabs not visited yet pick up the filter on their first load.
  Future<void> _reloadLoadedTabs() async {
    _tabInitialized[tabController.index] = true;
    await Future.wait([
      for (var index = 0; index < _tabInitialized.length; index++)
        if (_tabInitialized[index]) _reloadTab(index),
    ]);
  }

  /// Filtering runs on the server so that matches on unloaded pages are included.
  Future<ShowBillsResponse> _getBills(String status, int page) {
    return _repository.getBills(
      status: status,
      search: filterSearch.value,
      dateFilter: filterDate.value,
      sort: filterSort.value,
      page: page,
    );
  }

  // ─── New Tab ────────────────────────────────────────────────────────────────

  Future<void> refreshNewBills() => _fetchNewBills();
  Future<void> refreshBookedBills() => _fetchBookedBills();
  Future<void> refreshUpcomingBills() => _fetchUpcomingBills();

  Future<void> syncUpcomingBillsToCalendar() async {
    if (isSyncingCalendar.value) return;
    isSyncingCalendar.value = true;
    try {
      final bills = <ShowBill>[];
      var page = 1;
      var lastPage = 1;
      do {
        final response = await _repository.getBills(
          status: 'confirmed',
          page: page,
        );
        bills.addAll(response.bills);
        lastPage = response.meta.lastPage;
        page++;
      } while (page <= lastPage);

      final result = await SystemCalendarService.syncBills(bills);
      if (!result.permissionGranted) {
        AppSnackbar.showError(
          message: 'Vui lòng cấp quyền lịch để đồng bộ lịch biểu diễn.',
        );
      } else if (result.synced == 0) {
        AppSnackbar.showError(message: 'Không có lịch biểu diễn hợp lệ để đồng bộ.');
      } else {
        AppSnackbar.showSuccess(
          message: 'Đã đồng bộ ${result.synced} lịch biểu diễn vào lịch hệ thống.',
        );
      }
    } catch (error, stackTrace) {
      logger.e(
        '[Show] Unable to sync upcoming bills to calendar.',
        error: error,
        stackTrace: stackTrace,
      );
      AppSnackbar.showError(message: 'Không thể đồng bộ lịch biểu diễn.');
    } finally {
      isSyncingCalendar.value = false;
    }
  }

  Future<void> _fetchNewBills() async {
    final generation = ++_newGeneration;
    _newPage = 1;
    _newLastPage = 1;
    newBills.clear();
    isLoadMore.value = false;
    isLoading.value = true;

    try {
      final response = await _getBills('pending', _newPage);
      if (generation != _newGeneration) return;
      _newLastPage = response.meta.lastPage;
      newBills.addAll(response.bills);

      // A search or date filter narrows the total, so it is not the waiting count.
      if (filterSearch.value.isEmpty &&
          filterDate.value == 'all' &&
          Get.isRegistered<PartnerHomeController>()) {
        Get.find<PartnerHomeController>().syncWaitingBillCount(
          response.meta.total,
        );
      }
    } catch (error, stackTrace) {
      if (generation != _newGeneration) return;
      Get.snackbar('error'.tr, 'load_data_failed'.tr);
      logger.e(
        'Failed to load new bills',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      if (generation == _newGeneration) isLoading.value = false;
    }
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200 &&
        !isLoadMore.value &&
        _newPage < _newLastPage) {
      loadMore();
    }
  }

  Future<void> loadMore() async {
    final generation = _newGeneration;
    isLoadMore.value = true;
    _newPage++;
    try {
      final response = await _getBills('pending', _newPage);
      if (generation != _newGeneration) return;
      _newLastPage = response.meta.lastPage;
      newBills.addAll(response.bills);
    } catch (e) {
      if (generation == _newGeneration) _newPage--;
    } finally {
      if (generation == _newGeneration) isLoadMore.value = false;
    }
  }

  // ─── Confirmed bills (booked + upcoming tabs) ────────────────────────────────

  /// Reads confirmed bills from [fromPage] on and keeps those whose acceptance
  /// matches [accepted]. It reads on until enough turn up for the list to scroll
  /// or the pages run out, since a page may hold none of them.
  Future<({List<ShowBill> bills, int page, int lastPage})> _getConfirmedBills({
    required bool accepted,
    required int fromPage,
  }) async {
    final bills = <ShowBill>[];
    var page = fromPage;
    var lastPage = fromPage;
    while (true) {
      final response = await _repository.getBills(
        status: 'confirmed',
        search: filterSearch.value,
        dateFilter: filterDate.value,
        sort: filterSort.value,
        page: page,
        perPage: _confirmedPerPage,
      );
      lastPage = response.meta.lastPage;
      bills.addAll(response.bills.where((bill) => bill.isAccept == accepted));
      if (bills.length >= _minTabItems || page >= lastPage) break;
      page++;
    }
    return (bills: bills, page: page, lastPage: lastPage);
  }

  // ─── Booked Tab ──────────────────────────────────────────────────────────────

  Future<void> _fetchBookedBills() async {
    final generation = ++_bookedGeneration;
    _bookedPage = 1;
    _bookedLastPage = 1;
    bookedBills.clear();
    isBookedLoadMore.value = false;
    isBookedLoading.value = true;

    try {
      final result = await _getConfirmedBills(accepted: false, fromPage: 1);
      if (generation != _bookedGeneration) return;
      _bookedPage = result.page;
      _bookedLastPage = result.lastPage;
      bookedBills.addAll(result.bills);
    } catch (e) {
      if (generation != _bookedGeneration) return;
      Get.snackbar('error'.tr, 'load_data_failed'.tr);
      logger.e('Failed to load booked bills: $e');
    } finally {
      if (generation == _bookedGeneration) isBookedLoading.value = false;
    }
  }

  void _onBookedScroll() {
    if (bookedScrollController.position.pixels >=
            bookedScrollController.position.maxScrollExtent - 200 &&
        !isBookedLoadMore.value &&
        _bookedPage < _bookedLastPage) {
      loadMoreBooked();
    }
  }

  Future<void> loadMoreBooked() async {
    final generation = _bookedGeneration;
    isBookedLoadMore.value = true;
    try {
      final result = await _getConfirmedBills(
        accepted: false,
        fromPage: _bookedPage + 1,
      );
      if (generation != _bookedGeneration) return;
      _bookedPage = result.page;
      _bookedLastPage = result.lastPage;
      bookedBills.addAll(result.bills);
    } catch (e) {
      logger.e('Failed to load more booked bills: $e');
    } finally {
      if (generation == _bookedGeneration) isBookedLoadMore.value = false;
    }
  }

  /// The partner has read the bill the client booked them for. The bill leaves
  /// the booked tab and shows up in the upcoming tab.
  Future<void> acceptOrder(int billId) async {
    if (acceptingBillId.value != null) return;
    acceptingBillId.value = billId;
    try {
      if (!await _repository.acceptOrder(billId)) {
        throw StateError('accept-order did not return 200');
      }
      bookedBills.removeWhere((bill) => bill.id == billId);
      if (_tabInitialized[upcomingTab]) await _fetchUpcomingBills();
      AppSnackbar.showSuccess(message: 'accept_show_success'.tr);
    } catch (error, stackTrace) {
      logger.e(
        '[Show] [AcceptOrder] Failed for bill $billId',
        error: error,
        stackTrace: stackTrace,
      );
      AppSnackbar.showError(message: 'accept_show_failed'.tr);
      // The bill may have changed state, e.g. been cancelled, so resync.
      await _fetchBookedBills();
    } finally {
      acceptingBillId.value = null;
    }
  }

  // ─── Upcoming Tab ────────────────────────────────────────────────────────────

  Future<void> _fetchUpcomingBills() async {
    final generation = ++_upcomingGeneration;
    _upcomingPage = 1;
    _upcomingLastPage = 1;
    upcomingBills.clear();
    isUpcomingLoadMore.value = false;
    isUpcomingLoading.value = true;

    try {
      final result = await _getConfirmedBills(accepted: true, fromPage: 1);
      if (generation != _upcomingGeneration) return;
      _upcomingPage = result.page;
      _upcomingLastPage = result.lastPage;
      upcomingBills.addAll(result.bills);
    } catch (e) {
      if (generation != _upcomingGeneration) return;
      Get.snackbar('error'.tr, 'load_data_failed'.tr);
      logger.e('Failed to load upcoming bills: $e');
    } finally {
      if (generation == _upcomingGeneration) isUpcomingLoading.value = false;
    }
  }

  void _onUpcomingScroll() {
    if (upcomingScrollController.position.pixels >=
            upcomingScrollController.position.maxScrollExtent - 200 &&
        !isUpcomingLoadMore.value &&
        _upcomingPage < _upcomingLastPage) {
      loadMoreUpcoming();
    }
  }

  Future<void> loadMoreUpcoming() async {
    final generation = _upcomingGeneration;
    isUpcomingLoadMore.value = true;
    try {
      final result = await _getConfirmedBills(
        accepted: true,
        fromPage: _upcomingPage + 1,
      );
      if (generation != _upcomingGeneration) return;
      _upcomingPage = result.page;
      _upcomingLastPage = result.lastPage;
      upcomingBills.addAll(result.bills);
    } catch (e) {
      logger.e('Failed to load more upcoming bills: $e');
    } finally {
      if (generation == _upcomingGeneration) isUpcomingLoadMore.value = false;
    }
  }

  // ─── History Tab ─────────────────────────────────────────────────────────────

  Future<void> _fetchHistoryBills() async {
    final generation = ++_historyGeneration;
    _historyPage = 1;
    _historyLastPage = 1;
    historyBills.clear();
    isHistoryLoadMore.value = false;
    isHistoryLoading.value = true;

    try {
      final response = await _getBills('history', _historyPage);
      if (generation != _historyGeneration) return;
      _historyLastPage = response.meta.lastPage;
      historyBills.addAll(response.bills);
    } catch (e) {
      if (generation != _historyGeneration) return;
      Get.snackbar('error'.tr, 'load_data_failed'.tr);
      logger.e('Failed to load history bills: $e');
    } finally {
      if (generation == _historyGeneration) isHistoryLoading.value = false;
    }
  }

  void _onHistoryScroll() {
    if (historyScrollController.position.pixels >=
            historyScrollController.position.maxScrollExtent - 200 &&
        !isHistoryLoadMore.value &&
        _historyPage < _historyLastPage) {
      loadMoreHistory();
    }
  }

  Future<void> loadMoreHistory() async {
    final generation = _historyGeneration;
    isHistoryLoadMore.value = true;
    _historyPage++;
    try {
      final response = await _getBills('history', _historyPage);
      if (generation != _historyGeneration) return;
      _historyLastPage = response.meta.lastPage;
      historyBills.addAll(response.bills);
    } catch (e) {
      if (generation == _historyGeneration) _historyPage--;
    } finally {
      if (generation == _historyGeneration) isHistoryLoadMore.value = false;
    }
  }

  Future<ShowReview?> getBillReview(int billId) {
    return _repository.getBillReview(billId);
  }

  // ─── Complete Bill ────────────────────────────────────────────────────────────

  Future<bool> validateShowPhoto(XFile image) async {
    const maxSizeBytes = 20 * 1024 * 1024;
    const allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};

    final ext = image.name.split('.').last.toLowerCase();
    if (!allowedExtensions.contains(ext)) {
      AppSnackbar.showError(
        title: 'error'.tr,
        message: 'image_format_not_supported'.tr,
      );
      return false;
    }

    final size = await image.length();
    if (size > maxSizeBytes) {
      AppSnackbar.showError(
        title: 'error'.tr,
        message: 'show_photo_image_too_large'.tr,
      );
      return false;
    }

    return true;
  }

  Future<void> completeBill(int billId) async {
    final image = selectedCompletionImage.value;
    if (image == null) {
      AppSnackbar.showError(message: 'completion_photo_required'.tr);
      return;
    }

    isLoading.value = true;
    try {
      final success = await _repository.completeBill(billId, image);
      Get.back();

      if (!success) {
        refreshData();

        AppSnackbar.showError(message: 'load_data_failed'.tr);
        return;
      }

      selectedCompletionImage.value = null;
      final index = upcomingBills.indexWhere((b) => b.id == billId);
      if (index != -1) {
        final completedBill = upcomingBills[index].copyWith(
          status: 'completed',
        );
        upcomingBills.removeAt(index);
        historyBills.insert(0, completedBill);
      } else {
        await _fetchHistoryBills();
      }
      AppSnackbar.showSuccess(message: 'complete_bill_success'.tr);
    } on DioException catch (e) {
      if (e.error is PartnerWorkflowLockedException) {
        selectedCompletionImage.value = null;
        if (Get.isBottomSheetOpen ?? false) Get.back<void>();
        await _showWorkflowLockedDialog();
        return;
      }
      final statusCode = e.response?.statusCode;
      final message = e.response?.data?['message'] as String?;
      if (statusCode == 403) {
        logger.e('[Show] [CompleteBill] 403 Forbidden: $e');
        await _fetchUpcomingBills();
      } else if (statusCode == 422 &&
          message != null &&
          message.toLowerCase().contains('balance')) {
        AppSnackbar.showError(message: 'insufficient_balance'.tr);
        logger.e('[Show] [CompleteBill] 422 Insufficient balance: $e');
      } else {
        AppSnackbar.showError(message: message ?? 'load_data_failed'.tr);
        logger.e('[Show] [CompleteBill] Error $statusCode: $e');
      }
    } catch (e) {
      AppSnackbar.showError(message: 'load_data_failed'.tr);
      logger.e('[Show] [CompleteBill] Unexpected error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // ─── Mark In Job ─────────────────────────────────────────────────────────────

  Future<void> markInJob(int billId) async {
    final image = selectedImage.value;
    if (image == null) {
      AppSnackbar.showError(message: 'arrival_photo_required'.tr);
      return;
    }

    isLoading.value = true;
    try {
      final success = await _repository.markInJob(billId, image);
      Get.back();

      if (!success) {
        refreshData();

        AppSnackbar.showError(message: 'load_data_failed'.tr);
        return;
      }

      selectedImage.value = null;
      final index = upcomingBills.indexWhere((b) => b.id == billId);
      if (index != -1) {
        upcomingBills[index] = upcomingBills[index].copyWith(status: 'in_job');
      }
    } on DioException catch (e) {
      if (e.error is PartnerWorkflowLockedException) {
        selectedImage.value = null;
        if (Get.isBottomSheetOpen ?? false) Get.back<void>();
        await _showWorkflowLockedDialog();
        return;
      }
      final statusCode = e.response?.statusCode;
      final message = e.response?.data?['message'] as String?;
      if (statusCode == 403) {
        AppSnackbar.showError(message: message ?? 'forbidden'.tr);
      } else if (statusCode == 422) {
        AppSnackbar.showError(message: message ?? 'invalid_request'.tr);
      } else {
        AppSnackbar.showError(message: 'load_data_failed'.tr);
      }
      logger.e('[Show] [MarkInJob] Error $statusCode: $e');
      await _fetchUpcomingBills();
    } catch (e) {
      AppSnackbar.showError(message: 'load_data_failed'.tr);
      logger.e('[Show] [MarkInJob] Unexpected error: $e');
      await _fetchUpcomingBills();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _showWorkflowLockedDialog() async {
    await Get.dialog<void>(
      AlertDialog(
        title: const Text('Cần hoàn thành đơn quá hạn'),
        content: const Text(
          'Bạn cần hoàn thành các đơn đang quá hạn trước khi check-in hoặc hoàn thành đơn khác.',
        ),
        actions: [
          TextButton(
            onPressed: Get.back<void>,
            child: const Text('Đóng'),
          ),
          TextButton(
            onPressed: () {
              Get.back<void>();
              HandleNotificationTap.openPartnerActiveBills();
            },
            child: const Text('Xem đơn quá hạn'),
          ),
        ],
      ),
    );
  }

  Future<void> cancelAcceptBill(int billId) async {
    isLoading.value = true;
    try {
      final success = await _repository.cancelAcceptBill(billId);
      Get.back();

      if (!success) {
        refreshData();

        AppSnackbar.showError(message: 'cancel_book_show_failed'.tr);
        return;
      }

      newBills.removeWhere((b) => b.id == billId);

      if (Get.isRegistered<PartnerHomeController>()) {
        Get.find<PartnerHomeController>().updateShowDataOnCancelAccept();
      }
      if (Get.isRegistered<NewShowController>()) {
        Get.find<NewShowController>().refreshBills();
      }

      AppSnackbar.showSuccess(message: 'cancel_book_show_success'.tr);
    }
    // on DioException catch (e) {
    //   final statusCode = e.response?.statusCode;
    //   final message = e.response?.data?['message'] as String?;
    //   AppSnackbar.showError(message: message ?? 'cancel_book_show_failed'.tr);
    //   logger.e('[Show] [CancelBill] Error $statusCode: $e');
    //   await refreshData();
    // }
    catch (e) {
      AppSnackbar.showError(message: 'cancel_book_show_failed'.tr);
      logger.e('[Show] [CancelBill] Unexpected error: $e');
      await refreshData();
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    bookedScrollController.dispose();
    upcomingScrollController.dispose();
    historyScrollController.dispose();
    tabController.dispose();
    searchController.dispose();
    super.onClose();
  }
}
