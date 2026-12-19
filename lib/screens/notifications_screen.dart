import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'pay_at_venue_screen.dart';

/// 14 Notifications, opened from the Matches tab
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool? _accepted;

  Widget _card(IconData icon, String title, String subtitle,
          {VoidCallback? onTap, Widget? trailing}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 15),
          onTap: onTap,
          child: Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: AppColors.lime,
                child: Icon(icon, size: 18, color: AppColors.olive),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 3),
                    Text(subtitle,
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              if (trailing != null) trailing,
            ],
          ),
        ),
      );

  Widget _answer(String label, bool accept) => Padding(
        padding: const EdgeInsetsDirectional.only(start: 6),
        child: AppButton(
          label,
          height: 34,
          kind: accept ? ButtonKind.olive : ButtonKind.outline,
          onPressed: () => setState(() => _accepted = accept),
        ),
      );

  @override
  Widget build(BuildContext context) => AppPage(
        title: context.t('Notifications', 'الإشعارات'),
        showBack: true,
        onBack: () => appState.openTab(0),
        tab: 2,
        children: [
          Text(context.t('Today', 'النهارده'),
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.muted)),
          const SizedBox(height: 10),
          _card(
            Icons.group_add,
            context.t('Invitation from Ahmed', 'دعوة من أحمد'),
            context.t('Padel, Thu 8:00 PM', 'بادل، الخميس 8:00 م'),
            trailing: switch (_accepted) {
              null => Row(
                  children: [
                    _answer(context.t('Yes', 'موافق'), true),
                    _answer(context.t('No', 'لأ'), false),
                  ],
                ),
              true => Pill(context.t('Accepted', 'وافقت')),
              false => Pill(context.t('Declined', 'رفضت'),
                  color: AppColors.goldSoft, textColor: AppColors.goldText),
            },
          ),
          _card(
            Icons.check,
            context.t('Booking confirmed', 'تم تأكيد الحجز'),
            context.t('Green Club, court 2', 'جرين كلوب، ملعب 2'),
            onTap: () => context.push(const PayAtVenueScreen()),
          ),
          _card(
            Icons.chat_bubble,
            context.t('New message from Karim', 'رسالة جديدة من كريم'),
            context.t('See you at 8', 'أشوفك الساعة 8'),
            onTap: () => appState.openTab(3),
          ),
          const SizedBox(height: 18),
          Text(
              context.t('Invitation expires on its deadline',
                  'الدعوة بتنتهي مع انتهاء مهلتها'),
              style: Theme.of(context).textTheme.bodySmall),
        ],
      );
}
