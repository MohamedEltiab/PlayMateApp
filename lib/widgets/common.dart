import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../data/models.dart';

extension AppNav on BuildContext {
  Future<void> push(Widget page) =>
      Navigator.of(this).push<void>(MaterialPageRoute(builder: (_) => page));

  void replaceAll(Widget page) => Navigator.of(this).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => page), (_) => false);

  void snack(String message) => ScaffoldMessenger.of(this)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// "1.2 km · Padel, Tennis · 4.7"
String venueInfo(BuildContext context, Venue v) => [
      '${v.km} ${context.t('km', 'كم')}',
      v.sports.map((s) => context.l(s.label)).join(context.t(', ', '، ')),
      '${v.rating}',
    ].join(' · ');

String egp(BuildContext context, int amount) =>
    context.t('$amount EGP', '$amount جنيه');

/// Translucent card. The shadow is drawn only outside the card, because a
/// normal BoxShadow would show through the see-through fill.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color color;
  final Color borderColor;
  final Gradient? gradient;
  final VoidCallback? onTap;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 16,
    this.color = const Color(0x66FFFFFF),
    this.borderColor = AppColors.border,
    this.gradient,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.circular(radius);
    return CustomPaint(
      painter: _OuterShadow(radius),
      child: Material(
        type: MaterialType.transparency,
        child: Ink(
          decoration: BoxDecoration(
            color: gradient == null ? color : null,
            gradient: gradient,
            borderRadius: shape,
            border: Border.all(color: borderColor),
          ),
          child: InkWell(
            borderRadius: shape,
            onTap: onTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

class _OuterShadow extends CustomPainter {
  final double radius;
  const _OuterShadow(this.radius);

  @override
  void paint(Canvas canvas, Size size) {
    final card =
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    canvas
      ..save()
      ..clipPath(Path.combine(
        PathOperation.difference,
        Path()..addRect((Offset.zero & size).inflate(48)),
        Path()..addRRect(card),
      ))
      ..drawRRect(
        card.shift(const Offset(0, 8)),
        Paint()
          ..color = const Color(0x24000000)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_OuterShadow old) => old.radius != radius;
}

enum ButtonKind { orange, olive, outline }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final ButtonKind kind;
  final double height;

  const AppButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.kind = ButtonKind.orange,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    final outline = kind == ButtonKind.outline;
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: Size(0, height),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        backgroundColor: switch (kind) {
          ButtonKind.orange => AppColors.orangeButton,
          ButtonKind.olive => AppColors.oliveButton,
          ButtonKind.outline => const Color(0x66FFFFFF),
        },
        foregroundColor: outline ? AppColors.olive : Colors.white,
        side: outline ? const BorderSide(color: AppColors.olive) : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: TextStyle(
          fontFamily: context.isArabic ? 'Cairo' : 'Inter',
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
      child: Text(label, textAlign: TextAlign.center),
    );
  }
}

class AppField extends StatelessWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscure;
  final TextInputType? keyboardType;
  final int maxLines;
  final bool phone;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final double radius;

  const AppField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.obscure = false,
    this.keyboardType,
    this.maxLines = 1,
    this.phone = false,
    this.onSubmitted,
    this.onChanged,
    this.radius = 10,
  });

  @override
  Widget build(BuildContext context) {
    final field = GlassCard(
      radius: radius,
      padding: EdgeInsets.zero,
      color: const Color(0x99FFFFFF),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        maxLines: maxLines,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        keyboardType: phone ? TextInputType.phone : keyboardType,
        // Phone numbers read left to right in both languages.
        textDirection: phone ? TextDirection.ltr : null,
        textAlign:
            phone && context.isArabic ? TextAlign.right : TextAlign.start,
        style: const TextStyle(fontSize: 14, color: AppColors.ink),
        decoration: InputDecoration(
          hintText: hint,
          hintTextDirection: phone ? TextDirection.ltr : null,
          hintStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.muted),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        ),
      ),
    );
    if (label == null) return field;
    return Semantics(
      label: label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Text(label!, style: Theme.of(context).textTheme.bodySmall),
          ),
          const SizedBox(height: 5),
          field,
        ],
      ),
    );
  }
}

class AppChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const AppChip(this.label, {super.key, this.selected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GlassCard(
        radius: 17,
        color: selected ? AppColors.oliveButton : const Color(0xD9FFFFFF),
        borderColor: selected ? AppColors.olive : AppColors.border,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        onTap: onTap,
        child: Text(
          label,
          style: TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: selected ? Colors.white : AppColors.ink),
        ),
      ),
    );
  }
}

/// Small label such as "Tonight", "Pending" or a price.
class Pill extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const Pill(
    this.label, {
    super.key,
    this.color = AppColors.lime,
    this.textColor = AppColors.oliveDark,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 3),
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(12)),
        child: Text(
          label,
          style: TextStyle(
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight.w700,
              color: textColor),
        ),
      );
}

class ErrorNote extends StatelessWidget {
  final String? message;
  const ErrorNote(this.message, {super.key});

  @override
  Widget build(BuildContext context) => message == null
      ? const SizedBox.shrink()
      : Semantics(
          liveRegion: true,
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 20),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            decoration: BoxDecoration(
                color: AppColors.lime, borderRadius: BorderRadius.circular(10)),
            child: Text(message!,
                style: const TextStyle(fontSize: 12.5, color: AppColors.ink)),
          ),
        );
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 22, bottom: 9),
        child: Text(text, style: Theme.of(context).textTheme.titleMedium),
      );
}

class PageHeading extends StatelessWidget {
  final String title;
  final String? subtitle;
  const PageHeading(this.title, {super.key, this.subtitle});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(subtitle!, style: const TextStyle(color: AppColors.muted)),
            ],
          ],
        ),
      );
}

/// Placeholder where the real venue photo will go.
class PhotoBox extends StatelessWidget {
  final double? width;
  final double height;
  final Sport sport;
  final double radius;

  const PhotoBox({
    super.key,
    this.width,
    required this.height,
    required this.sport,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            color: AppColors.lime, borderRadius: BorderRadius.circular(radius)),
        child: Icon(
          sport == Sport.football ? Icons.sports_soccer : Icons.sports_tennis,
          size: height * .42,
          color: AppColors.olive.withAlpha(90),
        ),
      );
}

class InitialAvatar extends StatelessWidget {
  final String name;
  final double radius;
  const InitialAvatar(this.name, {super.key, this.radius = 17});

  @override
  Widget build(BuildContext context) => CircleAvatar(
        radius: radius,
        backgroundColor: AppColors.lime,
        child: Text(
          name.isEmpty ? '' : name.characters.first,
          style: TextStyle(
              fontSize: radius * .8,
              fontWeight: FontWeight.w700,
              color: AppColors.olive),
        ),
      );
}

/// The user's photo, or their initial when there is none.
class UserAvatar extends StatelessWidget {
  final double radius;
  const UserAvatar({super.key, required this.radius});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: appState,
        builder: (context, _) => appState.photo == null
            ? InitialAvatar(appState.name ?? context.l(mockUserName),
                radius: radius)
            : CircleAvatar(
                radius: radius, backgroundImage: MemoryImage(appState.photo!)),
      );
}

/// Four boxes driven by one hidden field, so paste and backspace just work.
class OtpField extends StatelessWidget {
  final TextEditingController controller;
  const OtpField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(
          height: 64,
          child: Stack(
            children: [
              ValueListenableBuilder(
                valueListenable: controller,
                builder: (context, value, _) => Row(
                  children: [
                    for (var i = 0; i < 4; i++) ...[
                      if (i > 0) const SizedBox(width: 12),
                      Expanded(child: _box(context, value.text, i)),
                    ],
                  ],
                ),
              ),
              Positioned.fill(
                child: Opacity(
                  opacity: 0,
                  alwaysIncludeSemantics: true,
                  child: TextField(
                    controller: controller,
                    autofocus: true,
                    showCursor: false,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _box(BuildContext context, String code, int index) => GlassCard(
        padding: EdgeInsets.zero,
        color: const Color(0x99FFFFFF),
        borderColor: index == code.length ? AppColors.olive : AppColors.border,
        child: SizedBox(
          height: 62,
          child: Center(
            child: Text(index < code.length ? code[index] : '',
                style: Theme.of(context).textTheme.headlineMedium),
          ),
        ),
      );
}

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) => TextButton(
        onPressed: appState.toggleLanguage,
        style: TextButton.styleFrom(
          backgroundColor: AppColors.oliveDark,
          foregroundColor: Colors.white,
          visualDensity: VisualDensity.compact,
        ),
        child: Text(context.isArabic ? 'English' : 'عربي'),
      );
}
