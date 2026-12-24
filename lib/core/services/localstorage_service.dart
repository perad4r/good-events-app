import 'package:get_storage/get_storage.dart' hide Data;

final box = GetStorage();

class StorageService {
  static dynamic readData({required String key}) {
    return box.read(key);
  }

  static bool checkData({required String key}) {
    return box.hasData(key);
  }

  static void writeStringData({required String key, required String value}) {
    box.write(key, value);
  }

  static void writeBoolData({required String key, required bool value}) {
    box.write(key, value);
  }

  static void writeMapData({
    required String key,
    required Map<String, dynamic> value,
  }) {
    box.write(key, value);
  }

  static dynamic readMapData({required String key, String mapKey = ''}) {
    final map = box.read<Map<String, dynamic>>(key);
    if (mapKey.isNotEmpty && map != null) {
      return map[mapKey];
    }
    return map;
  }

  //wirte single value to map data
  static void writeSingleMapData({
    required String key,
    required String mapKey,
    required dynamic value,
  }) {
    final map = box.read<Map<String, dynamic>>(key) ?? {};
    map[mapKey] = value;
    box.write(key, map);
  }

  static void removeData({required String key}) {
    box.remove(key);
  }

  static Future<String?> consumeStringData({required String key}) async {
    final String? value = box.read(key)?.toString();
    if (value != null) {
      await box.remove(key);
    }
    return value;
  }

  static void clearAllData() {
    final pushDeviceId = box.read<String>(LocalStorageKeys.pushDeviceId);
    final fcmToken = box.read<String>(LocalStorageKeys.fcmToken);
    final voipToken = box.read<String>(LocalStorageKeys.voipToken);
    final calendarPermissionPromptDisabled = box.read<bool>(
      LocalStorageKeys.calendarPermissionPromptDisabled,
    );
    box.erase();
    if (pushDeviceId != null && pushDeviceId.isNotEmpty) {
      box.write(LocalStorageKeys.pushDeviceId, pushDeviceId);
    }
    if (fcmToken != null && fcmToken.isNotEmpty) {
      box.write(LocalStorageKeys.fcmToken, fcmToken);
    }
    if (voipToken != null && voipToken.isNotEmpty) {
      box.write(LocalStorageKeys.voipToken, voipToken);
    }
    if (calendarPermissionPromptDisabled == true) {
      box.write(LocalStorageKeys.calendarPermissionPromptDisabled, true);
    }
  }

  static dynamic updateMapData({
    required String key,
    required String mapKey,
    required dynamic value,
  }) {
    final map = box.read<Map<String, dynamic>>(key) ?? {};
    map[mapKey] = value;
    box.write(key, map);
    return map;
  }
}

class LocalStorageKeys {
  static const String token = "token";
  static const String isTokenExist = "isTokenExist";

  static const String user = "user";

  static const String currentUIView = "current_ui_view";

  //Partner dashboard data
  static const String newBill = "new_bill";
  static const String waitingBill = "waiting_bill";
  static const String hasNotification = "has_notification";

  // Firebase Cloud Messaging
  static const String fcmToken = "fcm_token";
  static const String pushDeviceId = "push_device_id";
  static const String voipToken = "voip_token";

  // Pending deep link (from terminated-state notification tap)
  static const String pendingThreadId = "pending_thread_id";
  static const String pendingChatInvitation = "pending_chat_invitation";
  static const String pendingPartnerTabIndex = "pending_partner_tab_index";
  static const String pendingPartnerShowTabIndex =
      "pending_partner_show_tab_index";
  static const String pendingPartnerShowBillId = "pending_partner_show_bill_id";
  static const String pendingPartnerRoute = "pending_partner_route";
  static const String pendingPartnerRouteReviews = "reviews";
  static const String pendingClientTabIndex = "pending_client_tab_index";
  static const String invitedChatMemberships = "invited_chat_memberships";

  // Active audio call recovery marker. Agora credentials are never persisted.
  static const String activeCallRecovery = "active_call_recovery";

  // Recently ended call ids (call_id -> epoch ms), used to drop late
  // `incoming_call` pushes. See EndedCallRegistry.
  static const String endedCallIds = "ended_call_ids";

  // App settings
  static const String locale = "locale";
  static const String settings = "settings";
  static const String calendarPermissionPromptDisabled =
      "calendar_permission_prompt_disabled";
}
