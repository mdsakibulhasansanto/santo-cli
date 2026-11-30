import '../config/env.dart';
import '../constants/app_config.dart';

abstract final class Validators {
  static final RegExp _bdPhone = RegExp(AppConfig.bdPhonePattern);
  static final RegExp _email = RegExp(AppConfig.emailPattern);
  static final RegExp _digits = RegExp(r'^\d+$');

  /// Supabase stores phone numbers without the leading '+'.
  static const String _plus = '+';

  static bool isValidPhone(String phone) => _bdPhone.hasMatch(phone.trim());

  static bool isValidEmail(String email) => _email.hasMatch(email.trim());

  static bool isValidOtp(String otp) => otp.length == Env.otpLength && _digits.hasMatch(otp);

  /// 01XXXXXXXXX -> +8801XXXXXXXXX
  static String toE164(String phone) => '${AppConfig.countryCode}${phone.trim()}';

  /// 01XXXXXXXXX -> 8801XXXXXXXXX (how profiles.phone is stored)
  static String toStoredPhone(String phone) => toE164(phone).replaceFirst(_plus, '');

  /// "8801712345678" (as stored) -> "01712345678" (as people write it).
  static String toLocalPhone(String stored) {
    final code = AppConfig.countryCode.replaceFirst(_plus, '');
    final value = stored.trim().replaceFirst(_plus, '');
    return value.startsWith(code) ? value.substring(code.length) : value;
  }
}
