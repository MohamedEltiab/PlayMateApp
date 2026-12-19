import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'pay_at_venue_screen.dart';

/// 12 Booking confirmed
class BookingConfirmedScreen extends StatelessWidget {
  const BookingConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final b = appState.booking;
    final text = Theme.of(context).textTheme;
    final comma = context.t(', ', '، ');
    return AppPage(
      title: context.t('Done', 'تم'),
      children: [
        const SizedBox(height: 8),
        const Center(
          child: CircleAvatar(
            radius: 48,
            backgroundColor: AppColors.lime,
            child: Text('OK',
                style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: AppColors.olive)),
          ),
        ),
        const SizedBox(height: 10),
        Text(context.t('Booking confirmed', 'تم تأكيد الحجز'),
            textAlign: TextAlign.center, style: text.headlineMedium),
        const SizedBox(height: 6),
        Text(
          context.t('Status: Confirmed | Payment: Unpaid',
              'الحالة: مؤكد | الدفع: لم يُدفع'),
          textAlign: TextAlign.center,
          style: text.bodySmall,
        ),
        const SizedBox(height: 26),
        GlassCard(
          color: const Color(0x99FFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${context.l(b.court.name)}$comma${context.l(b.venue.name)}',
                  style: text.titleSmall),
              const SizedBox(height: 6),
              Text('${context.l(b.day.label)}$comma${context.l(b.slot.range)}',
                  style: text.bodySmall),
              const SizedBox(height: 6),
              Text(
                  context.t('Players: Omar, Ahmed, Karim, Youssef',
                      'اللاعبين: عمر، أحمد، كريم، يوسف'),
                  style: text.bodySmall),
              const SizedBox(height: 8),
              Pill(context.t('Unpaid', 'لم يُدفع'),
                  color: AppColors.goldSoft, textColor: AppColors.goldText),
            ],
          ),
        ),
        const SizedBox(height: 28),
        AppButton(
          context.t('Add to calendar', 'أضف للتقويم'),
          kind: ButtonKind.outline,
          onPressed: () => context.snack(context.t(
              'Calendar is not connected yet', 'التقويم لسه مش متوصل')),
        ),
        const SizedBox(height: 12),
        AppButton(
          context.t('Open booking', 'افتح الحجز'),
          kind: ButtonKind.olive,
          onPressed: () => context.push(const PayAtVenueScreen()),
        ),
      ],
    );
  }
}
