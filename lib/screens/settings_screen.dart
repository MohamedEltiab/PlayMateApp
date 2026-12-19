import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../data/mock_data.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'auth_screens.dart';
import 'profile_setup_screen.dart';

/// 18 Settings and logout
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _row(BuildContext context, String label, String value,
          [VoidCallback? onTap]) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: GlassCard(
          onTap: onTap,
          child: Row(
            children: [
              Text(label, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(width: 12),
              Expanded(
                child: Text(value,
                    textAlign: TextAlign.end,
                    style: Theme.of(context).textTheme.bodySmall),
              ),
            ],
          ),
        ),
      );

  void _logOut(BuildContext context) {
    context.replaceAll(const SignInScreen());
    appState.signOut();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: appState,
        builder: (context, _) => AppPage(
          title: context.t('Settings', 'الإعدادات'),
          showBack: true,
          tab: 4,
          children: [
            PageHeading(context.t('Settings', 'الإعدادات')),
            GlassCard(
              color: const Color(0x99FFFFFF),
              child: Column(
                children: [
                  Row(
                    children: [
                      const UserAvatar(radius: 26),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(appState.name ?? context.l(mockUserName),
                                style: Theme.of(context).textTheme.titleMedium),
                            Text(context.t('Name and photo', 'الاسم والصورة'),
                                style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      context.t('Edit name or photo', 'عدّل الاسم أو الصورة'),
                      kind: ButtonKind.outline,
                      height: 44,
                      onPressed: () =>
                          context.push(const ProfileSetupScreen(editing: true)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _row(
                context,
                context.t('Language', 'اللغة'),
                context.t('English / Arabic', 'عربي / إنجليزي'),
                appState.toggleLanguage),
            _row(
              context,
              context.t('Notifications', 'الإشعارات'),
              appState.notificationsOn
                  ? context.t('On', 'شغالة')
                  : context.t('Off', 'مقفولة'),
              () => appState.update(
                  () => appState.notificationsOn = !appState.notificationsOn),
            ),
            _row(
                context,
                context.t('Privacy', 'الخصوصية'),
                context.t(
                    'Phone and email stay hidden', 'الموبايل والإيميل مخفيين')),
            _row(context, context.t('About PlayMate', 'عن PlayMate'), 'v0.1'),
            const SizedBox(height: 18),
            AppButton(
              context.t('Log out', 'تسجيل الخروج'),
              kind: ButtonKind.outline,
              onPressed: () => _logOut(context),
            ),
          ],
        ),
      );
}
