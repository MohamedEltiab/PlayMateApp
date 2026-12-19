import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'settings_screen.dart';

/// 16 Profile and history
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showQr(BuildContext context) => showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: AppColors.cream,
          title: Text(context.t('My QR', 'الكود بتاعي'),
              textAlign: TextAlign.center),
          // Sample icon. The real code comes with the backend.
          content: const Icon(Icons.qr_code_2, size: 200, color: AppColors.ink),
        ),
      );

  Widget _stat(BuildContext context, String value, String label) => Expanded(
        child: GlassCard(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Text(value,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w700)),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final sports = appState.favourites
        .map((s) => context.l(s.label))
        .join(context.t(', ', '، '));
    return AppPage(
      title: context.t('Profile', 'حسابي'),
      tab: 4,
      children: [
        const Center(child: UserAvatar(radius: 40)),
        const SizedBox(height: 10),
        Text(appState.name ?? context.l(mockUserName),
            textAlign: TextAlign.center, style: text.titleLarge),
        Text(
          [
            appState.city ?? context.t('Nasr City', 'مدينة نصر'),
            if (sports.isNotEmpty) sports,
          ].join(' | '),
          textAlign: TextAlign.center,
          style: text.bodySmall,
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            _stat(context, '24', context.t('Matches', 'ماتشات')),
            const SizedBox(width: 9),
            _stat(context, '6', context.t('Venues', 'ملاعب')),
            const SizedBox(width: 9),
            _stat(context, '4.8', context.t('Rating', 'التقييم')),
          ],
        ),
        SectionTitle(context.t('Match history', 'ماتشاتك السابقة')),
        for (final match in mockHistory) ...[
          GlassCard(
            child: Row(
              children: [
                Expanded(
                    child:
                        Text(context.l(match.title), style: text.titleSmall)),
                Text(context.l(match.date), style: text.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: AppButton(context.t('My QR', 'الكود بتاعي'),
                  kind: ButtonKind.outline, onPressed: () => _showQr(context)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: AppButton(context.t('Settings', 'الإعدادات'),
                  kind: ButtonKind.outline,
                  onPressed: () => context.push(const SettingsScreen())),
            ),
          ],
        ),
      ],
    );
  }
}
