import 'dart:math';
import 'package:flutter/material.dart';

/// Device type enum for broad categorization
enum DeviceType { mobile, tablet, desktop }

/// Orientation shorthand
enum AppOrientation { portrait, landscape }

/// ------------------------------------------------------------------
///  ResponsiveHelper
///
///  Usage – call once per build/initState:
///    ResponsiveHelper.init(context);
///
///  Then use anywhere in the widget tree:
///    ResponsiveHelper.w(16)        → scaled width value
///    ResponsiveHelper.h(24)        → scaled height value
///    ResponsiveHelper.sp(14)       → scaled font size
///    ResponsiveHelper.r(8)         → scaled radius / padding
/// ------------------------------------------------------------------
class ResponsiveHelper {
  const ResponsiveHelper._internal();

  // ── Raw screen dimensions ──────────────────────────────────────────
  static late double _screenWidth;
  static late double _screenHeight;
  static late double _pixelRatio;
  static late double _statusBarHeight;
  static late double _bottomBarHeight;
  static late double _textScaleFactor;

  // ── Design baseline ────────────────────────────────────────────────
  static const double _designWidth = 390.0;
  static const double _designHeight = 844.0;

  // ── Scale factors ──────────────────────────────────────────────────
  static late double _widthScale;
  static late double _heightScale;
  static late double _textScale;
  static late double _radiusScale;

  static bool _initialized = false;
  static Size? _lastSize;

  // ──────────────────────────────────────────────────────────────────
  //  INIT  –  Optimized for Keyboard Transitions
  // ──────────────────────────────────────────────────────────────────
  static void init(BuildContext context) {
    // We use sizeOf to strictly depend only on dimensions.
    // This prevents thousands of widgets from rebuilding when the keyboard popup
    // changes viewInsets (but size stays the same).
    final Size size = MediaQuery.sizeOf(context);

    if (_initialized && _lastSize == size) {
      return;
    }

    final mq = MediaQuery.of(context);
    _lastSize = size;
    _screenWidth = size.width;
    _screenHeight = size.height;
    _pixelRatio = mq.devicePixelRatio;
    _statusBarHeight = mq.padding.top;
    _bottomBarHeight = mq.padding.bottom;
    _textScaleFactor = mq.textScaler.scale(1.0);

    _widthScale = _screenWidth / _designWidth;
    _heightScale = _screenHeight / _designHeight;
    _textScale = min(_widthScale, _heightScale);
    _radiusScale = (_widthScale + _heightScale) / 2;

    _initialized = true;
  }

  static void _checkInit() {
    assert(
      _initialized,
      'ResponsiveHelper.init(context) must be called first.',
    );
  }

  // SCREEN GETTERS
  static double get screenWidth {
    _checkInit();
    return _screenWidth;
  }

  static double get screenHeight {
    _checkInit();
    return _screenHeight;
  }

  static double get pixelRatio {
    _checkInit();
    return _pixelRatio;
  }

  static double get statusBarHeight {
    _checkInit();
    return _statusBarHeight;
  }

  static double get bottomBarHeight {
    _checkInit();
    return _bottomBarHeight;
  }

  // DEVICE TYPE
  static DeviceType get deviceType {
    _checkInit();
    final shortestSide = min(_screenWidth, _screenHeight);
    if (shortestSide >= 900) return DeviceType.desktop;
    if (shortestSide >= 600) return DeviceType.tablet;
    return DeviceType.mobile;
  }

  static bool get isMobile => deviceType == DeviceType.mobile;
  static bool get isTablet => deviceType == DeviceType.tablet;
  static bool get isDesktop => deviceType == DeviceType.desktop;

  static AppOrientation get orientation {
    _checkInit();
    return _screenWidth > _screenHeight
        ? AppOrientation.landscape
        : AppOrientation.portrait;
  }

  static bool get isPortrait => orientation == AppOrientation.portrait;
  static bool get isLandscape => orientation == AppOrientation.landscape;

  // CORE SCALING METHODS
  static double w(double value) {
    _checkInit();
    return value * _widthScale;
  }

  static double h(double value) {
    _checkInit();
    return value * _heightScale;
  }

  static double sp(double value, {double? min, double? max}) {
    _checkInit();
    double scaled = value * _textScale / _textScaleFactor;
    if (min != null && scaled < min) scaled = min;
    if (max != null && scaled > max) scaled = max;
    return scaled;
  }

  static double r(double value) {
    _checkInit();
    return value * _radiusScale;
  }

  static double wp(double fraction) {
    _checkInit();
    return _screenWidth * fraction;
  }

  static double hp(double fraction) {
    _checkInit();
    return _screenHeight * fraction;
  }

  static T value<T>({required T mobile, T? tablet, T? desktop}) {
    _checkInit();
    switch (deviceType) {
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.mobile:
        return mobile;
    }
  }

  // LAYOUT HELPERS
  static int get gridCrossAxisCount => value(mobile: 2, tablet: 3, desktop: 4);
  static double get horizontalPadding =>
      value(mobile: w(16), tablet: w(24), desktop: w(32));
  static double get verticalPadding =>
      value(mobile: h(16), tablet: h(20), desktop: h(24));
  static EdgeInsets get pagePadding => EdgeInsets.symmetric(
    horizontal: horizontalPadding,
    vertical: verticalPadding,
  );
  static EdgeInsets get cardPadding => EdgeInsets.all(r(12));

  // TEXT STYLE PRESETS
  static TextStyle displayLarge({
    Color? color,
    FontWeight weight = FontWeight.bold,
  }) => TextStyle(
    fontSize: sp(32, min: 26, max: 48),
    fontWeight: weight,
    color: color,
    height: 1.2,
  );
  static TextStyle headlineMedium({
    Color? color,
    FontWeight weight = FontWeight.w600,
  }) => TextStyle(
    fontSize: sp(24, min: 20, max: 36),
    fontWeight: weight,
    color: color,
    height: 1.3,
  );
  static TextStyle titleLarge({
    Color? color,
    FontWeight weight = FontWeight.w600,
  }) => TextStyle(
    fontSize: sp(20, min: 16, max: 28),
    fontWeight: weight,
    color: color,
    height: 1.35,
  );
  static TextStyle bodyLarge({
    Color? color,
    FontWeight weight = FontWeight.normal,
  }) => TextStyle(
    fontSize: sp(16, min: 13, max: 22),
    fontWeight: weight,
    color: color,
    height: 1.5,
  );
  static TextStyle bodyMedium({
    Color? color,
    FontWeight weight = FontWeight.normal,
  }) => TextStyle(
    fontSize: sp(14, min: 12, max: 18),
    fontWeight: weight,
    color: color,
    height: 1.5,
  );
  static TextStyle labelSmall({
    Color? color,
    FontWeight weight = FontWeight.w500,
  }) => TextStyle(
    fontSize: sp(11, min: 10, max: 14),
    fontWeight: weight,
    color: color,
    letterSpacing: 0.5,
    height: 1.4,
  );

  // WIDGET SIZE PRESETS
  static double get appBarHeight => value(mobile: h(56), tablet: h(64));
  static double get bottomNavHeight => value(mobile: h(60), tablet: h(70));
  static double get iconSizeMd => r(24);
  static double get iconSizeSm => r(18);
  static double get iconSizeLg => r(32);
  static double get buttonHeight => value(mobile: h(48), tablet: h(52));
  static double get buttonWidth => screenWidth - (horizontalPadding * 2);
  static double get cardRadius => r(12);
  static double get buttonRadius => r(10);
  static double get inputRadius => r(8);

  // SPACING SHORTCUTS
  static SizedBox get vXS => SizedBox(height: h(4));
  static SizedBox get vSM => SizedBox(height: h(8));
  static SizedBox get vMD => SizedBox(height: h(16));
  static SizedBox get vLG => SizedBox(height: h(24));
  static SizedBox get vXL => SizedBox(height: h(32));

  static SizedBox get hXS => SizedBox(width: w(4));
  static SizedBox get hSM => SizedBox(width: w(8));
  static SizedBox get hMD => SizedBox(width: w(16));
  static SizedBox get hLG => SizedBox(width: w(24));
  static SizedBox get hXL => SizedBox(width: w(32));
}

extension ResponsiveContext on BuildContext {
  ResponsiveHelper get responsive {
    ResponsiveHelper.init(this);
    return const ResponsiveHelper._internal();
  }

  double rw(double v) {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.w(v);
  }

  double rh(double v) {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.h(v);
  }

  double rsp(double v) {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.sp(v);
  }

  double rr(double v) {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.r(v);
  }

  double rwp(double fraction) {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.wp(fraction);
  }

  double rhp(double fraction) {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.hp(fraction);
  }

  bool get isTablet {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.isTablet;
  }

  bool get isMobile {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.isMobile;
  }

  bool get isDesktop {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.isDesktop;
  }

  DeviceType get deviceType {
    ResponsiveHelper.init(this);
    return ResponsiveHelper.deviceType;
  }
}

extension ResponsiveNumExtension on num {
  double rw(BuildContext context) => context.rw(toDouble());
  double rh(BuildContext context) => context.rh(toDouble());
  double rsp(BuildContext context) => context.rsp(toDouble());
  double rr(BuildContext context) => context.rr(toDouble());
  double t(BuildContext context) => rw(context);
}
