/// Supabase table, column and RPC names. Keep in sync with the SQL schema.
abstract final class DbTables {
  static const String profiles = 'profiles';
  static const String appSettings = 'app_settings';
  static const String notifications = 'notifications';
  static const String supportTickets = 'support_tickets';
  static const String supportMessages = 'support_messages';
  static const String schema = 'public';
}

abstract final class DbColumns {
  static const String id = 'id';
  static const String userId = 'user_id';
  static const String createdAt = 'created_at';
  static const String updatedAt = 'updated_at';
  static const String isActive = 'is_active';
  static const String sortOrder = 'sort_order';

  // profiles
  static const String fullName = 'full_name';
  static const String email = 'email';
  static const String phone = 'phone';
  static const String avatarUrl = 'avatar_url';
  static const String locale = 'locale';
  static const String address = 'address';

  // app_settings
  static const String key = 'key';
  static const String value = 'value';

  // support_tickets / support_messages
  static const String subject = 'subject';
  static const String message = 'message';
  static const String adminReply = 'admin_reply';
  static const String ticketId = 'ticket_id';
  static const String senderId = 'sender_id';
  static const String fromAdmin = 'from_admin';

  /// notifications.app / devices.app: which app a row is for (null = all).
  static const String app = 'app';

  // notifications
  static const String title = 'title';
  static const String body = 'body';
  static const String type = 'type';
  static const String data = 'data';
  static const String isRead = 'is_read';
}

/// Realtime channel name prefixes.
abstract final class RealtimeChannels {
  static const String supportChat = 'support-chat';
  static const String inbox = 'inbox';
}

abstract final class DbFunctions {
  static const String registerDevice = 'register_device';
  static const String unregisterDevice = 'unregister_device';
  static const String devGetTestOtp = 'dev_get_test_otp';
}

abstract final class DbParams {
  static const String deviceId = 'p_device_id';
  static const String platform = 'p_platform';
  static const String fcmToken = 'p_fcm_token';
  static const String app = 'p_app';
  static const String phone = 'p_phone';
  static const String code = 'p_code';
}

abstract final class StorageBuckets {
  static const String avatars = 'avatars';
}

/// `notifications.type` values the customer app understands.
abstract final class NotificationTypes {
  /// Support answered in a chat (data: ticket_id).
  static const String support = 'support';
}

/// Keys inside `notifications.data`.
abstract final class NotificationData {
  static const String event = 'event';
  static const String notificationId = 'notification_id';
  static const String ticketId = 'ticket_id';
  static const String type = 'type';
}
