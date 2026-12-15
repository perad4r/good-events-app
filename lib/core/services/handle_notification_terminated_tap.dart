import 'package:sukientotapp/core/services/localstorage_service.dart';
import 'package:sukientotapp/core/utils/logger.dart';
import 'package:sukientotapp/features/partner/show/controller.dart';

class HandleNotificationTerminatedTap {
  static void handleTap(Map<String, dynamic>? data) {
    if (data == null) {
      logger.w('[HandleNotificationTerminatedTap] Received tap with null data');
      return;
    }
    if (data['type']?.toString() == 'incoming_call') {
      HandleNotificationTerminatedTap().handleIncomingCall(data);
      return;
    }
    final code = data['code'];
    if (code != null) {
      switch (code) {
        case 'NEW_BILL_DETAIL':
          HandleNotificationTerminatedTap().handleNewBillDetailCode(data);
          break;
        case 'BILL_CONFIRMED':
          HandleNotificationTerminatedTap().handleBillConfirmedCode(data);
          break;
        case 'BILL_RECEIVED':
          HandleNotificationTerminatedTap().handleBillReceivedCode(data);
          break;
        case 'NEW_MESSAGE':
          HandleNotificationTerminatedTap().handleNewMessageCode(data);
          break;
        case 'CHAT_INVITATION':
          HandleNotificationTerminatedTap().handleChatInvitationCode(data);
          break;
        case 'NEW_REVIEW_RECEIVED':
          HandleNotificationTerminatedTap().handleNewReviewReceivedCode(data);
          break;
        case 'BILL_COMPLETED_REMINDER':
          HandleNotificationTerminatedTap().handleBillCompletedReminderCode(
            data,
          );
          break;
        case 'PRICE_INCREASE_REQUEST_CREATED':
        case 'PRICE_INCREASE_REQUEST_STATUS_UPDATED':
          HandleNotificationTerminatedTap().handleNewMessageCode(data);
          break;
        default:
          logger.w('[HandleNotificationTerminatedTap] Unknown code: $code');
      }
    } else {
      logger.w(
        '[HandleNotificationTerminatedTap] Received tap without code: $data',
      );
    }
  }

  void handleIncomingCall(Map<String, dynamic> data) {
    final threadId = int.tryParse(data['thread_id']?.toString() ?? '');
    if (threadId == null) return;
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingThreadId,
      value: threadId.toString(),
    );
  }

  void handleNewBillDetailCode(Map<String, dynamic> data) {
    logger.i(
      '[HandleNotificationTerminatedTap] Handling tap for new bill detail',
    );
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingClientTabIndex,
      value: '1',
    );
    logger.i('[HandleNotificationTerminatedTap] Saved pendingClientTabIndex=1');
  }

  void handleBillConfirmedCode(Map<String, dynamic> data) {
    logger.i(
      '[HandleNotificationTerminatedTap] Handling tap for bill confirmed',
    );
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingPartnerTabIndex,
      value: '1',
    );
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingPartnerShowTabIndex,
      value: ShowController.bookedTab.toString(),
    );
    final billId = data['bill_id']?.toString();
    if (billId != null) {
      StorageService.writeStringData(
        key: LocalStorageKeys.pendingPartnerShowBillId,
        value: billId,
      );
    }
    logger.i(
      '[HandleNotificationTerminatedTap] Saved pendingPartnerTabIndex=1, pendingPartnerShowTabIndex=1',
    );
  }

  void handleBillCompletedReminderCode(Map<String, dynamic> data) {
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingPartnerTabIndex,
      value: '1',
    );
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingPartnerShowTabIndex,
      value: ShowController.upcomingTab.toString(),
    );
  }

  void handleBillReceivedCode(Map<String, dynamic> data) {
    logger.i(
      '[HandleNotificationTerminatedTap] Handling tap for bill received',
    );
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingPartnerTabIndex,
      value: '2',
    );
    StorageService.removeData(key: LocalStorageKeys.pendingPartnerShowTabIndex);
    logger.i(
      '[HandleNotificationTerminatedTap] Saved pendingPartnerTabIndex=2',
    );
  }

  void handleNewMessageCode(Map<String, dynamic> data) {
    logger.i('[HandleNotificationTerminatedTap] Handling tap for new message');
    final threadId = data['thread_id']?.toString();
    if (threadId == null) {
      logger.w(
        '[HandleNotificationTerminatedTap] NEW_MESSAGE tap missing thread_id',
      );
      return;
    }
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingThreadId,
      value: threadId,
    );
    logger.i(
      '[HandleNotificationTerminatedTap] Saved pendingThreadId=$threadId',
    );
  }

  void handleChatInvitationCode(Map<String, dynamic> data) {
    final threadId = data['thread_id']?.toString();
    if (threadId == null || threadId.isEmpty) {
      logger.w(
        '[HandleNotificationTerminatedTap] CHAT_INVITATION missing thread_id',
      );
      return;
    }

    StorageService.writeMapData(
      key: LocalStorageKeys.pendingChatInvitation,
      value: Map<String, dynamic>.from(data),
    );
    final role = StorageService.readMapData(
      key: LocalStorageKeys.user,
      mapKey: 'role',
    )?.toString();
    if (role == 'client') {
      StorageService.writeStringData(
        key: LocalStorageKeys.pendingClientTabIndex,
        value: '2',
      );
    } else if (role == 'partner') {
      StorageService.writeStringData(
        key: LocalStorageKeys.pendingPartnerTabIndex,
        value: '3',
      );
    }
  }

  void handleNewReviewReceivedCode(Map<String, dynamic> data) {
    logger.i(
      '[HandleNotificationTerminatedTap] Handling tap for new review received',
    );
    StorageService.writeStringData(
      key: LocalStorageKeys.pendingPartnerRoute,
      value: LocalStorageKeys.pendingPartnerRouteReviews,
    );
    logger.i(
      '[HandleNotificationTerminatedTap] Saved pendingPartnerRoute=reviews',
    );
  }
}
