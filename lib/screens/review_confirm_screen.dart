import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'booking_confirmed_screen.dart';

/// 11 Review and confirm
class ReviewConfirmScreen extends StatelessWidget {
  const ReviewConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = appState;
    final rows = [
      (context.t('Venue', 'الملعب'), context.l(s.venue.name)),
      (context.t('Court', 'الكورت'), context.l(s.court.name)),
      (
        context.t('Date', 'التاريخ'),
        '${context.l(s.day.label)}${context.t(', ', '، ')}'
            '${context.l(s.slot.label)}'
      ),
      (
        context.t('Players', 'اللاعبين'),
        context.t('4 (3 accepted)', '4 (3 وافقوا)')
      ),
      (context.t('Price', 'السعر'), egp(context, s.court.price)),
    ];
    return AppPage(
      title: context.t('Review', 'المراجعة'),
      showBack: true,
      bottom: AppButton(
        context.t('Confirm booking', 'أكّد الحجز'),
        onPressed: () {
          appState.confirmBooking();
          // Back from the confirmation goes home, not into the old steps.
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute<void>(
                builder: (_) => const BookingConfirmedScreen()),
            (route) => route.isFirst,
          );
        },
      ),
      children: [
        PageHeading(context.t('Review your booking', 'راجع حجزك')),
        GlassCard(
          color: const Color(0x99FFFFFF),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              for (final (label, value) in rows)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Text(label,
                          style: const TextStyle(color: AppColors.muted)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(value,
                            textAlign: TextAlign.end,
                            style:
                                const TextStyle(fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GlassCard(
          color: const Color(0x80EEF0D2),
          borderColor: const Color(0x80FFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  context.t('No online payment now', 'مفيش دفع أونلاين دلوقتي'),
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, color: AppColors.oliveDark)),
              const SizedBox(height: 4),
              Text(
                  context.t('You pay in the app when you are at the venue',
                      'هتدفع من التطبيق وإنت في الملعب'),
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
