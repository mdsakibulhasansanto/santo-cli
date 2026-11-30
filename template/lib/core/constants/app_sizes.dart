/// Spacing, radius and size tokens. Use these instead of raw numbers.
abstract final class AppSizes {
  // Spacing
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  // Screen padding
  static const double screenPadding = lg;

  // Radius
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
  static const double radiusFull = 999;

  // Components
  static const double buttonHeight = 52;
  static const double buttonHeightSm = 40;
  static const double inputHeight = 52;
  static const double iconSm = 16;
  static const double iconMd = 24;

  /// Back chevron in app bars: a little smaller so it looks light, like iOS.
  static const double backIcon = 22;

  /// Line icons are drawn at this share of their box (Material-like margin).
  static const double iconGlyphScale = 0.82;
  static const double iconLg = 32;
  static const double iconXl = 64;
  static const double iconHero = 96;
  static const double dotSize = 8;

  /// Lists load the next page when this close to the bottom.
  static const double loadMoreThreshold = 200;
  static const double dotActiveWidth = 24;
  static const double borderWidth = 1;

  // Bottom navigation
  static const double navBarHeight = 72;

  static const double navIcon = 24;
  static const double navShadowBlur = 24;

  // Avatar
  static const double avatar = 48;
  static const double avatarRing = 2;
  static const double avatarLarge = 72;
  static const double avatarXl = 96;
  static const double avatarBadge = 20;
  static const double avatarBadgeIcon = 12;
  static const double heroRadius = 28;

  // Home
  static const double bannerHeight = 140;
  static const double locationField = 56;

  // Empty states
  static const double emptyArtHeight = 150;
  static const double emptyButtonWidth = 220;
  static const double emptyTopGap = 80;

  // Top tabs
  static const double tabIndicatorWidth = 40;
  static const double tabIndicatorHeight = 3;

  // Brand logo (font sizes live in ThemeConfig.textStyles)
  static const double logoBadge = 40;
  static const double logoBadgeLarge = 64;
  static const double logoBadgeRadiusFactor = 0.28;
  static const double logoIconFactor = 0.6;

  /// A chat bubble takes at most this share of the screen width.
  static const double chatBubbleWidthFactor = 0.8;

  /// Time and tick inside a chat bubble.
  static const double chatMetaIcon = 14;
  static const double chatMetaFont = 11;

  /// Support logo in the chat header.
  static const double chatHeaderAvatar = 36;

  /// Dot on a request whose last message is from support.
  static const double unreadDot = 10;

}
