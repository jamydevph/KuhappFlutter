import 'package:flutter/material.dart';

abstract final class KuhappShape {
  static const card = BorderRadius.all(Radius.circular(20));
  static const field = BorderRadius.all(Radius.circular(16));
  static const banner = BorderRadius.all(Radius.circular(16));
  static const dialog = BorderRadius.all(Radius.circular(24));
  static const sheet = BorderRadius.vertical(top: Radius.circular(28));

  static const double largeButtonHeight = 56;
  static const double buttonHeight = 52;
  static const double compactButtonHeight = 44;
  static const double chipHeight = 36;
  static const double touchTarget = 44;
  static const double tileGap = 4;
  static const double screenPadding = 24;

  static const bannerShadow = [
    BoxShadow(color: Color(0x14000000), offset: Offset(0, 4), blurRadius: 14),
  ];

  static const toastShadow = [
    BoxShadow(color: Color(0x40000000), offset: Offset(0, 8), blurRadius: 24),
  ];

  static const dialogShadow = [
    BoxShadow(color: Color(0x2E000000), offset: Offset(0, 12), blurRadius: 32),
  ];
}
