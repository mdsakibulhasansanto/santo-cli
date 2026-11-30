import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../constants/app_config.dart';

/// Reads runtime config from the `.env` file. Never hardcode keys in code.
abstract final class Env {
  static const String fileName = '.env';
  static const String _true = 'true';

  /// Safe before `.env` is loaded (e.g. in unit tests): returns null.
  static String? _get(String key) => dotenv.isInitialized ? dotenv.maybeGet(key) : null;

  static String get supabaseUrl => _get('SUPABASE_URL') ?? '';
  static String get supabasePublishableKey => _get('SUPABASE_PUBLISHABLE_KEY') ?? '';

  static bool get isSupabaseConfigured =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;

  /// Digits in the SMS code. Must match Supabase Auth > Providers > Phone > "SMS OTP Length".
  static int get otpLength => int.tryParse(_get('OTP_LENGTH') ?? '') ?? AppConfig.defaultOtpLength;

  /// Test mode: shows the SMS code on screen (no SMS gateway yet) and the test
  /// buttons. Works in release APKs too, so a client can try the app; the
  /// server still decides: the code only appears while Admin → Settings →
  /// Test mode → "Show the login code on screen" is on. Set DEV_OTP_ENABLED=false
  /// in `.env` for the final store build.
  static bool get isTestOtpEnabled => _get('DEV_OTP_ENABLED') == _true;
}
