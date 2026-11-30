/// Route paths and names. Do not type a route string anywhere else.
abstract final class RoutePaths {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String completeProfile = '/complete-profile';

  // Bottom navigation tabs
  static const String home = '/home';
  static const String inbox = '/inbox';
  static const String settings = '/settings';

  // Other full-screen pages
  static const String editProfile = '/edit-profile';
  static const String policy = '/policy';
  static const String support = '/support';
  static const String ticketIdParam = 'ticketId';
  static const String supportChatPattern = '/support/:$ticketIdParam';
  static String supportChat(String ticketId) => '/support/$ticketId';
}

abstract final class RouteNames {
  static const String splash = 'splash';
  static const String onboarding = 'onboarding';
  static const String login = 'login';
  static const String otp = 'otp';
  static const String completeProfile = 'completeProfile';
  static const String home = 'home';
  static const String settings = 'settings';
  static const String editProfile = 'editProfile';
  static const String policy = 'policy';
  static const String inbox = 'inbox';
  static const String support = 'support';
  static const String supportChat = 'supportChat';
}
