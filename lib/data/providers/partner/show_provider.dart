import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sukientotapp/core/services/api_service.dart';
import 'package:sukientotapp/domain/api_url.dart';

class ShowProvider {
  final ApiService _apiService;

  ShowProvider(this._apiService);

  Future<Map<String, dynamic>> getBills({
    required String status,
    String? search,
    String dateFilter = 'all',
    String updatedAt = 'all',
    bool? isAccept,
    String sort = 'date_asc',
    int page = 1,
    int perPage = 5,
  }) async {
    final queryParams = <String, dynamic>{
      'date_filter': dateFilter,
      'sort': sort,
      'page': page,
      'per_page': perPage,
    };

    // Only sent when set: the server treats a missing value as "no filter".
    if (updatedAt != 'all') {
      queryParams['updated_at'] = updatedAt;
    }
    if (isAccept != null) {
      queryParams['is_accept'] = isAccept;
    }

    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }

    final endpoint =
        status == 'history'
            ? AppUrl.partnerBillsHistory
            : AppUrl.partnerBills(status);

    final response = await _apiService.dio.get(
      endpoint,
      queryParameters: queryParams,
    );

    if (response.statusCode == 200) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception('Failed to load bills for status: $status');
    }
  }

  Future<String?> getBillCode(int billId) async {
    final response = await _apiService.dio.get(
      AppUrl.partnerBillDetail(billId),
    );
    final body = response.data;
    final bill = body is Map ? body['bill'] : null;
    return bill is Map ? bill['code']?.toString() : null;
  }

  /// Marks that the partner has read and accepted the bill the client booked.
  Future<bool> acceptOrder(int billId) async {
    final response = await _apiService.dio.post(
      AppUrl.partnerBillAcceptOrder(billId),
    );
    return response.statusCode == 200;
  }

  Future<bool> markInJob(int billId, XFile image) async {
    final formData = FormData.fromMap({
      'arrival_photo': await MultipartFile.fromFile(
        image.path,
        filename: image.name,
      ),
    });
    final response = await _apiService.dio.post(
      AppUrl.partnerBillMarkInJob(billId),
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.statusCode == 200;
  }

  Future<bool> completeBill(int billId, XFile image) async {
    final formData = FormData.fromMap({
      'completion_photo': await MultipartFile.fromFile(
        image.path,
        filename: image.name,
      ),
    });
    final response = await _apiService.dio.post(
      AppUrl.partnerBillComplete(billId),
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.statusCode == 200;
  }

  Future<bool> cancelAcceptBill(int billId) async {
    final response = await _apiService.dio.post(AppUrl.billCancel(billId));
    return response.statusCode == 200;
  }

  Future<Map<String, dynamic>> getBillReview(int billId) async {
    final response = await _apiService.dio.get(AppUrl.partnerBillReview(billId));

    if (response.statusCode == 200) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception('Failed to load review for bill: $billId');
    }
  }
}
