import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';

/// The shared page: patterned background, green header, scrolling content,
/// an optional button pinned to the bottom and the optional tab bar.
class AppPage extends StatelessWidget {
  final String title;
  final bool showBack;
  final VoidCallback? onBack;
  final List<Widget> children;
  final Widget? bottom;
  final int? tab;
  final Widget? headerAction;
  final Widget? floating;

  /// The sign-in screens use two solid circles instead of the orange glow.
  final bool authStyle;
  final bool glowAtEnd;

  const AppPage({
    super.key,
    required this.title,
    required this.children,
    this.showBack = false,
    this.onBack,
    this.bottom,
    this.tab,
    this.headerAction,
    this.floating,
    this.authStyle = false,
    this.glowAtEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    return Stack(
      children: [
        Positioned.fill(
          child: _Background(authStyle: authStyle, glowAtEnd: glowAtEnd),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                children: [
                  _header(context, padding.top),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                      children: children,
                    ),
                  ),
                  if (bottom != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
                      child: SizedBox(width: double.infinity, child: bottom),
                    ),
                  if (tab != null)
                    AppTabBar(current: tab!)
                  else
                    SizedBox(height: padding.bottom),
                ],
              ),
            ),
          ),
          floatingActionButton: floating == null
              ? null
              : Padding(
                  padding: const EdgeInsets.only(bottom: 76),
                  child: floating,
                ),
        ),
      ],
    );
  }

  Widget _header(BuildContext context, double top) => Container(
        height: top + 50,
        padding: EdgeInsetsDirectional.only(
            top: top, start: showBack ? 10 : 24, end: 16),
        child: Row(
          children: [
            if (showBack)
              IconButton(
                tooltip: context.t('Back', 'رجوع'),
                visualDensity: VisualDensity.compact,
                onPressed: onBack ?? () => Navigator.maybePop(context),
                icon: const Icon(Icons.chevron_left,
                    color: Colors.white, size: 28),
              ),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (headerAction != null) headerAction!,
          ],
        ),
      );
}

class _Background extends StatelessWidget {
  final bool authStyle;
  final bool glowAtEnd;

  const _Background({required this.authStyle, required this.glowAtEnd});

  static Widget _radial(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withAlpha(0)]),
        ),
      );

  static Widget _solid(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          // Solid, with a soft edge.
          gradient: RadialGradient(
              stops: const [0, .93, 1],
              colors: [color, color, color.withAlpha(0)]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return ExcludeSemantics(
      child: LayoutBuilder(builder: (context, box) {
        final w = box.maxWidth, h = box.maxHeight;
        // Positions come from the 390 x 844 design frame.
        final scale = math.max(w / 390, h / 844);
        Widget picture(String asset, double iw, double ih, double centreY) =>
            Positioned(
              left: (w - iw * scale) / 2,
              top: h * centreY / 844 - ih * scale / 2,
              width: iw * scale,
              height: ih * scale,
              child: Image.asset(asset, fit: BoxFit.fill),
            );
        return ColoredBox(
          color: AppColors.cream,
          child: Stack(
            children: [
              picture('assets/images/bg_glow.png', 940, 940, 600),
              picture('assets/images/bg_badge.png', 560, 672, 456),
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: top + 68,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0, .6, 1],
                      colors: [
                        AppColors.headerTop,
                        AppColors.headerMid,
                        Color(0x00F8F4EA),
                      ],
                    ),
                  ),
                ),
              ),
              PositionedDirectional(
                start: w * .31,
                top: -90,
                child: _radial(160, const Color(0xBFA9BC4A)),
              ),
              if (authStyle) ...[
                PositionedDirectional(
                  end: -100,
                  top: -40,
                  child: _solid(200, const Color(0xFFD6E04E)),
                ),
                PositionedDirectional(
                  start: -70,
                  top: h * .6635,
                  child: _solid(240, AppColors.orange),
                ),
              ] else ...[
                PositionedDirectional(
                  end: -10,
                  top: -60,
                  child: _radial(160, const Color(0xBFA9BC4A)),
                ),
                PositionedDirectional(
                  start: glowAtEnd ? null : -20,
                  end: glowAtEnd ? -20 : null,
                  top: top - 14,
                  child: _radial(120, const Color(0x73E4733F)),
                ),
              ],
            ],
          ),
        );
      }),
    );
  }
}

class AppTabBar extends StatelessWidget {
  final int current;

  const AppTabBar({super.key, required this.current});

  static const _items = [
    (L('Home', 'الرئيسية'), Icons.home_rounded),
    (L('Search', 'بحث'), Icons.search_rounded),
    (L('Matches', 'ماتشاتي'), Icons.sports_tennis_rounded),
    (L('Chat', 'الشات'), Icons.chat_bubble_rounded),
    (L('Profile', 'حسابي'), Icons.person_rounded),
  ];

  void _open(BuildContext context, int index) {
    appState.openTab(index);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          14, 0, 14, 12 + MediaQuery.paddingOf(context).bottom),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(34),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2.25, sigmaY: 2.25),
          child: Container(
            height: 68,
            decoration: BoxDecoration(
              color: const Color(0x99FFFFFF),
              borderRadius: BorderRadius.circular(34),
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            child: Row(
              children: [
                for (final (i, item) in _items.indexed)
                  Expanded(child: _tab(context, i, item.$1, item.$2)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(BuildContext context, int index, L label, IconData icon) {
    final selected = index == current;
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _open(context, index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: selected ? AppColors.olive : AppColors.lime,
              child: Icon(icon,
                  size: 15, color: selected ? Colors.white : AppColors.olive),
            ),
            const SizedBox(height: 3),
            Text(
              context.l(label),
              maxLines: 1,
              textScaler: TextScaler.noScaling,
              style: TextStyle(
                fontSize: 12,
                height: 1.35,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                color: selected ? AppColors.olive : AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
