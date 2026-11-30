abstract final class AppConfig {
  static const String appName = 'AmarBazar';

  /// Support: hotline key in app_settings and message limits.
  static const String supportPhoneSetting = 'support_phone';
  static const int supportTicketsLimit = 20;
  static const int supportSubjectMaxLength = 80;
  static const int supportMessageMaxLength = 1000;

  /// Lines of the opening message shown on a request card.
  static const int supportPreviewLines = 2;
  static const int supportMessageLines = 4;

  /// Greeting on Home: morning before this hour, afternoon before the next.
  static const int morningEndsAt = 12;
  static const int afternoonEndsAt = 17;

  // Language
  static const String englishLocale = 'en';
  static const String banglaLocale = 'bn';

  /// First-time language, until the user picks one. Most users read Bangla.
  static const String defaultLocale = banglaLocale;

  // Money and text
  static const String currencySymbol = '৳';
  static const String nameSeparator = ' · ';

  // Phone, email and OTP
  static const String countryCode = '+88';
  static const String plusSign = '+';

  /// Supabase stores phone numbers without the leading '+'.
  static const String intlPrefix = '+';

  /// Bangladesh mobile: 01 + operator digit (3-9) + 8 digits.
  static const String bdPhonePattern = r'^01[3-9]\d{8}$';
  static const String emailPattern = r'^[^@\s]+@[^@\s]+\.[^@\s]+$';
  static const int phoneLength = 11;

  /// Supabase "SMS OTP Length" (Auth > Providers > Phone). Override with OTP_LENGTH in .env.
  static const int defaultOtpLength = 6;
  static const int otpResendSeconds = 30;

  /// Test OTP: how many times to ask the server, and the wait between tries.
  static const int testOtpAttempts = 3;
  static const Duration testOtpRetryDelay = Duration(seconds: 1);

  // Network and storage
  static const Duration networkTimeout = Duration(seconds: 15);

  /// Path of public storage files after the Supabase URL.
  static const String storagePublicPath = '/storage/v1/object/public';

  /// Added to the photo URL so phones load the new photo, not a cached one.
  static const String cacheBustParam = 'v';

  // Profile photo: resized on the phone, stored as avatars/<user_id>/avatar.jpg
  static const double avatarMaxWidth = 512;
  static const int avatarQuality = 85;
  static const String avatarFileName = 'avatar.jpg';
  static const String avatarContentType = 'image/jpeg';

  // Misc
  static const String phoneScheme = 'tel';
  static const int maxRating = 5;

  /// Inbox messages loaded per page.
  static const int inboxPageSize = 30;

  /// Badges show "9+" above this.
  static const int badgeMax = 9;
}
