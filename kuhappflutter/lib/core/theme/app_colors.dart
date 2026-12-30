import 'package:flutter/material.dart';

@immutable
class KuhappColors extends ThemeExtension<KuhappColors> {
  const KuhappColors({
    required this.background,
    required this.card,
    required this.field,
    required this.line,
    required this.skeleton,
    required this.ink,
    required this.inkSoft,
    required this.accentText,
    required this.dangerText,
    required this.successText,
    required this.disabledText,
    required this.accent,
    required this.onAccent,
    required this.danger,
    required this.onDanger,
    required this.infoSurface,
    required this.infoInk,
    required this.warningSurface,
    required this.warningInk,
    required this.dangerSurface,
    required this.dangerInk,
    required this.toast,
    required this.toastInk,
    required this.toastAction,
    required this.toastDanger,
    required this.toastSuccess,
    required this.toastWarning,
    required this.scrim,
  });

  final Color background;
  final Color card;
  final Color field;
  final Color line;
  final Color skeleton;
  final Color ink;
  final Color inkSoft;
  final Color accentText;
  final Color dangerText;
  final Color successText;
  final Color disabledText;
  final Color accent;
  final Color onAccent;
  final Color danger;
  final Color onDanger;
  final Color infoSurface;
  final Color infoInk;
  final Color warningSurface;
  final Color warningInk;
  final Color dangerSurface;
  final Color dangerInk;
  final Color toast;
  final Color toastInk;
  final Color toastAction;
  final Color toastDanger;
  final Color toastSuccess;
  final Color toastWarning;
  final Color scrim;

  static const viewerBackground = Color(0xFF000000);
  static const scannerBackground = Color(0xFF111111);
  static const scanFrame = Color(0xFFF08A6E);
  static const mediaDanger = Color(0xFFF2918A);

  static const light = KuhappColors(
    background: Color(0xFFFBF6EE),
    card: Color(0xFFFFFFFF),
    field: Color(0xFFF3EADF),
    line: Color(0xFFEADFD2),
    skeleton: Color(0xFFEFE5D8),
    ink: Color(0xFF2A2421),
    inkSoft: Color(0xFF6B5F57),
    accentText: Color(0xFFB03E26),
    dangerText: Color(0xFFB3261E),
    successText: Color(0xFF2F7A4B),
    disabledText: Color(0xFF9C8F85),
    accent: Color(0xFFC4472D),
    onAccent: Color(0xFFFFFFFF),
    danger: Color(0xFFB3261E),
    onDanger: Color(0xFFFFFFFF),
    infoSurface: Color(0xFFF3EADF),
    infoInk: Color(0xFF2A2421),
    warningSurface: Color(0xFFFFF0D2),
    warningInk: Color(0xFF5E4100),
    dangerSurface: Color(0xFFFCE4E1),
    dangerInk: Color(0xFF8C1D18),
    toast: Color(0xFF2A2421),
    toastInk: Color(0xFFFBF6EE),
    toastAction: Color(0xFFF3A088),
    toastDanger: Color(0xFFF2918A),
    toastSuccess: Color(0xFF7FD1A0),
    toastWarning: Color(0xFFF5C451),
    scrim: Color(0x802A2421),
  );

  static const dark = KuhappColors(
    background: Color(0xFF1C1714),
    card: Color(0xFF27201C),
    field: Color(0xFF322923),
    line: Color(0xFF3A302A),
    skeleton: Color(0xFF332A24),
    ink: Color(0xFFF5EDE4),
    inkSoft: Color(0xFFBBAEA3),
    accentText: Color(0xFFF3A088),
    dangerText: Color(0xFFF2918A),
    successText: Color(0xFF7FD1A0),
    disabledText: Color(0xFF7D7068),
    accent: Color(0xFFF08A6E),
    onAccent: Color(0xFF1C1714),
    danger: Color(0xFFF2918A),
    onDanger: Color(0xFF1C1714),
    infoSurface: Color(0xFF322923),
    infoInk: Color(0xFFF5EDE4),
    warningSurface: Color(0xFF3A2E14),
    warningInk: Color(0xFFF5D58A),
    dangerSurface: Color(0xFF3D2220),
    dangerInk: Color(0xFFF7B4AE),
    toast: Color(0xFFF5EDE4),
    toastInk: Color(0xFF1C1714),
    toastAction: Color(0xFFB03E26),
    toastDanger: Color(0xFFB3261E),
    toastSuccess: Color(0xFF7FD1A0),
    toastWarning: Color(0xFFF5C451),
    scrim: Color(0xB30B0908),
  );

  static KuhappColors of(BuildContext context) =>
      Theme.of(context).extension<KuhappColors>()!;

  List<(String, Color)> get named => [
    ('background', background),
    ('card', card),
    ('field', field),
    ('line', line),
    ('skeleton', skeleton),
    ('ink', ink),
    ('inkSoft', inkSoft),
    ('accentText', accentText),
    ('dangerText', dangerText),
    ('successText', successText),
    ('disabledText', disabledText),
    ('accent', accent),
    ('onAccent', onAccent),
    ('danger', danger),
    ('onDanger', onDanger),
    ('infoSurface', infoSurface),
    ('infoInk', infoInk),
    ('warningSurface', warningSurface),
    ('warningInk', warningInk),
    ('dangerSurface', dangerSurface),
    ('dangerInk', dangerInk),
    ('toast', toast),
    ('toastInk', toastInk),
    ('toastAction', toastAction),
    ('toastDanger', toastDanger),
    ('toastSuccess', toastSuccess),
    ('toastWarning', toastWarning),
    ('scrim', scrim),
  ];

  @override
  KuhappColors copyWith() => this;

  @override
  KuhappColors lerp(KuhappColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return KuhappColors(
      background: mix(background, other.background),
      card: mix(card, other.card),
      field: mix(field, other.field),
      line: mix(line, other.line),
      skeleton: mix(skeleton, other.skeleton),
      ink: mix(ink, other.ink),
      inkSoft: mix(inkSoft, other.inkSoft),
      accentText: mix(accentText, other.accentText),
      dangerText: mix(dangerText, other.dangerText),
      successText: mix(successText, other.successText),
      disabledText: mix(disabledText, other.disabledText),
      accent: mix(accent, other.accent),
      onAccent: mix(onAccent, other.onAccent),
      danger: mix(danger, other.danger),
      onDanger: mix(onDanger, other.onDanger),
      infoSurface: mix(infoSurface, other.infoSurface),
      infoInk: mix(infoInk, other.infoInk),
      warningSurface: mix(warningSurface, other.warningSurface),
      warningInk: mix(warningInk, other.warningInk),
      dangerSurface: mix(dangerSurface, other.dangerSurface),
      dangerInk: mix(dangerInk, other.dangerInk),
      toast: mix(toast, other.toast),
      toastInk: mix(toastInk, other.toastInk),
      toastAction: mix(toastAction, other.toastAction),
      toastDanger: mix(toastDanger, other.toastDanger),
      toastSuccess: mix(toastSuccess, other.toastSuccess),
      toastWarning: mix(toastWarning, other.toastWarning),
      scrim: mix(scrim, other.scrim),
    );
  }
}
