import 'package:flutter/material.dart';

abstract final class KuhappText {
  static const displayFamily = 'Fraunces';
  static const bodyFamily = 'DM Sans';

  static const display = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
    height: 1.1,
  );
  static const screenTitle = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 34,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
  );
  static const appName = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 30,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
  );
  static const title = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
  );
  static const titleMedium = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 26,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
  );
  static const sheetTitle = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
  );
  static const header = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
  );
  static const dialogTitle = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 21,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
  );
  static const eventName = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    fontVariations: _display600,
  );
  static const stateTitle = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    fontVariations: _display700,
  );
  static const cardName = TextStyle(
    fontFamily: displayFamily,
    letterSpacing: 0,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    fontVariations: _display600,
  );
  static const buttonLarge = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    fontVariations: _body700,
  );
  static const buttonStrong = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    fontVariations: _body700,
  );
  static const button = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    fontVariations: _body600,
  );
  static const body = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    fontVariations: _body400,
  );
  static const strong = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    fontVariations: _body700,
  );
  static const buttonSmall = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    fontVariations: _body600,
  );
  static const bodySmall = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    fontVariations: _body400,
  );
  static const strongSmall = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    fontVariations: _body700,
  );
  static const label = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontVariations: _body600,
  );
  static const chip = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    fontVariations: _body500,
  );
  static const meta = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontVariations: _body400,
  );
  static const captionStrong = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    fontVariations: _body700,
  );
  static const uploadState = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    fontVariations: _body600,
  );
  static const caption = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    fontVariations: _body400,
  );
  static const badge = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    fontVariations: _body700,
  );
  static const videoLength = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    fontVariations: _body600,
  );
  static const note = TextStyle(
    fontFamily: bodyFamily,
    letterSpacing: 0,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontVariations: _body400,
  );

  static const all = <(String, TextStyle)>[
    ('display', display),
    ('screenTitle', screenTitle),
    ('appName', appName),
    ('title', title),
    ('titleMedium', titleMedium),
    ('sheetTitle', sheetTitle),
    ('header', header),
    ('dialogTitle', dialogTitle),
    ('eventName', eventName),
    ('stateTitle', stateTitle),
    ('cardName', cardName),
    ('buttonLarge', buttonLarge),
    ('buttonStrong', buttonStrong),
    ('button', button),
    ('body', body),
    ('strong', strong),
    ('buttonSmall', buttonSmall),
    ('bodySmall', bodySmall),
    ('strongSmall', strongSmall),
    ('label', label),
    ('chip', chip),
    ('meta', meta),
    ('captionStrong', captionStrong),
    ('uploadState', uploadState),
    ('caption', caption),
    ('badge', badge),
    ('videoLength', videoLength),
    ('note', note),
  ];

  static const _display600 = [
    FontVariation('opsz', 9),
    FontVariation('SOFT', 0),
    FontVariation('WONK', 1),
    FontVariation('wght', 600),
  ];

  static const _display700 = [
    FontVariation('opsz', 9),
    FontVariation('SOFT', 0),
    FontVariation('WONK', 1),
    FontVariation('wght', 700),
  ];

  static const _body400 = [
    FontVariation('opsz', 14),
    FontVariation('wght', 400),
  ];

  static const _body500 = [
    FontVariation('opsz', 14),
    FontVariation('wght', 500),
  ];

  static const _body600 = [
    FontVariation('opsz', 14),
    FontVariation('wght', 600),
  ];

  static const _body700 = [
    FontVariation('opsz', 14),
    FontVariation('wght', 700),
  ];
}
