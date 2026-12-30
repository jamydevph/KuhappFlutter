import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuhappflutter/core/theme/app_colors.dart';
import 'package:kuhappflutter/core/theme/app_shape.dart';
import 'package:kuhappflutter/core/theme/app_typography.dart';
import 'package:kuhappflutter/core/theme/theme_mode_provider.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_banner.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_button.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_dialog.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_sheet.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_skeleton.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_state_view.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_text_field.dart';
import 'package:kuhappflutter/core/widgets/kuhapp_toast.dart';

class TokenPreviewPage extends ConsumerWidget {
  const TokenPreviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Token preview')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
        children: [
          Row(
            spacing: 8,
            children: [
              for (final (label, value) in const [
                ('Light', ThemeMode.light),
                ('Dark', ThemeMode.dark),
                ('Auto', ThemeMode.system),
              ])
                Expanded(
                  child: KuhappButton(
                    label: label,
                    size: KuhappButtonSize.compact,
                    variant: mode == value
                        ? KuhappButtonVariant.primary
                        : KuhappButtonVariant.secondary,
                    onPressed: () =>
                        ref.read(themeModeProvider.notifier).set(value),
                  ),
                ),
            ],
          ),
          const _Section('Buttons', _Buttons()),
          const _Section('Fields', _Fields()),
          const _Section('Banners', _Banners()),
          const _Section('Toasts, dialogs and sheet', _Overlays()),
          const _Section('Empty and error', _States()),
          const _Section('Loading', _Skeletons()),
          const _Section('Colours', _Colours()),
          const _Section('Type', _Type()),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.child);

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: KuhappText.sheetTitle),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _Stack extends StatelessWidget {
  const _Stack(this.children);

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 12,
    children: children,
  );
}

class _Buttons extends StatelessWidget {
  const _Buttons();

  @override
  Widget build(BuildContext context) => _Stack([
    KuhappButton(
      label: 'Large',
      size: KuhappButtonSize.large,
      onPressed: () {},
    ),
    KuhappButton(label: 'Default', onPressed: () {}),
    KuhappButton(
      label: 'Add photos & videos',
      icon: Icons.add_rounded,
      onPressed: () {},
    ),
    KuhappButton(label: 'Loading…', loading: true, onPressed: () {}),
    const KuhappButton(label: 'Disabled', onPressed: null),
    KuhappButton(
      label: 'Secondary',
      variant: KuhappButtonVariant.secondary,
      onPressed: () {},
    ),
    KuhappButton(
      label: 'Delete event',
      variant: KuhappButtonVariant.dangerOutline,
      onPressed: () {},
    ),
  ]);
}

class _Fields extends StatefulWidget {
  const _Fields();

  @override
  State<_Fields> createState() => _FieldsState();
}

class _FieldsState extends State<_Fields> {
  final _name = TextEditingController(text: 'Ana Reyes');
  final _email = TextEditingController(text: 'ana.reyes@');

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _Stack([
    KuhappTextField(label: 'Name', controller: _name),
    const KuhappTextField(label: 'Location', hint: 'Optional'),
    KuhappTextField(
      label: 'Email',
      controller: _email,
      errorText: 'Enter a valid email address.',
    ),
  ]);
}

class _Banners extends StatelessWidget {
  const _Banners();

  @override
  Widget build(BuildContext context) => _Stack([
    KuhappBanner(
      message: 'Verify your email: we sent a link.',
      actionLabel: 'Resend',
      onAction: () {},
    ),
    const KuhappBanner(
      message: "You're offline. Showing what's saved.",
      tone: KuhappBannerTone.warning,
    ),
    KuhappBanner(
      message: "Couldn't save: no connection. Nothing changed.",
      tone: KuhappBannerTone.danger,
      actionLabel: 'Retry',
      onAction: () {},
    ),
  ]);
}

class _Overlays extends StatelessWidget {
  const _Overlays();

  @override
  Widget build(BuildContext context) {
    Widget open(String label, VoidCallback onPressed) => KuhappButton(
      label: label,
      variant: KuhappButtonVariant.secondary,
      size: KuhappButtonSize.compact,
      onPressed: onPressed,
    );
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        open(
          'Neutral toast',
          () => KuhappToast.show(context, 'Paolo Santos was removed'),
        ),
        open(
          'Success toast',
          () => KuhappToast.show(
            context,
            'Saved to Photos',
            tone: KuhappToastTone.success,
          ),
        ),
        open(
          'Error toast',
          () => KuhappToast.show(
            context,
            "Couldn't remove: no connection",
            tone: KuhappToastTone.error,
            actionLabel: 'Retry',
          ),
        ),
        open(
          'Confirm',
          () => showKuhappConfirm(
            context,
            title: 'Make a new code?',
            message:
                'The old QR and code stop working right away. '
                'Guests already in stay in.',
            confirmLabel: 'Make new code',
          ),
        ),
        open(
          'Destructive',
          () => showKuhappConfirm(
            context,
            title: 'Delete this event?',
            message:
                'Every photo and video in it is deleted for everyone. '
                "This can't be undone.",
            confirmLabel: 'Delete event',
            destructive: true,
          ),
        ),
        open(
          'Sheet',
          () => showKuhappSheet<void>(
            context,
            title: 'Add photos & videos',
            builder: (context) => Row(
              spacing: 10,
              children: [
                Expanded(
                  child: KuhappButton(
                    label: 'Camera',
                    variant: KuhappButtonVariant.secondary,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                Expanded(
                  child: KuhappButton(
                    label: 'Gallery',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _States extends StatelessWidget {
  const _States();

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    Widget card(Widget child) => DecoratedBox(
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: KuhappShape.card,
        border: Border.all(color: c.line),
      ),
      child: child,
    );
    return _Stack([
      card(
        KuhappStateView.empty(
          compact: true,
          icon: Icons.photo_camera_outlined,
          title: 'No photos yet',
          message: 'Be the first to add one.',
          actions: [
            KuhappButton(
              label: 'Add photos',
              size: KuhappButtonSize.compact,
              onPressed: () {},
            ),
          ],
        ),
      ),
      card(
        KuhappStateView.error(
          compact: true,
          title: "Couldn't load this",
          message: 'Check your internet and try again.',
          actions: [
            KuhappButton(
              label: 'Try again',
              size: KuhappButtonSize.compact,
              variant: KuhappButtonVariant.secondary,
              onPressed: () {},
            ),
          ],
        ),
      ),
    ]);
  }
}

class _Skeletons extends StatelessWidget {
  const _Skeletons();

  @override
  Widget build(BuildContext context) =>
      const KuhappSkeleton(child: _Stack([SkeletonCard(), SkeletonTileRow()]));
}

class _Colours extends StatelessWidget {
  const _Colours();

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final (name, color) in c.named)
          SizedBox(
            width: 96,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: KuhappShape.field,
                    border: Border.all(color: c.line),
                  ),
                ),
                const SizedBox(height: 4),
                Text(name, style: KuhappText.note.copyWith(color: c.inkSoft)),
              ],
            ),
          ),
      ],
    );
  }
}

class _Type extends StatelessWidget {
  const _Type();

  @override
  Widget build(BuildContext context) {
    final c = KuhappColors.of(context);
    return _Stack([
      for (final (name, style) in KuhappText.all)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: KuhappText.note.copyWith(color: c.inkSoft)),
            Text("Ana & Miguel's Wedding", style: style.copyWith(color: c.ink)),
          ],
        ),
    ]);
  }
}
