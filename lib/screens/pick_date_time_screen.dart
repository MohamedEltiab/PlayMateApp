import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'create_match_screen.dart';

/// 09 Pick court, date, time
class PickDateTimeScreen extends StatelessWidget {
  const PickDateTimeScreen({super.key});

  Widget _day(BuildContext context, BookingDay day) {
    final selected = day == appState.day;
    final color = selected ? Colors.white : AppColors.ink;
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: GlassCard(
          radius: 14,
          color: selected ? AppColors.oliveButton : const Color(0xD9FFFFFF),
          borderColor: selected ? AppColors.olive : AppColors.border,
          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 12),
          onTap: () => appState.update(() => appState.day = day),
          child: Column(
            children: [
              FittedBox(
                child: Text(context.l(day.weekday),
                    style: TextStyle(fontSize: 12, color: color)),
              ),
              const SizedBox(height: 4),
              Text('${day.date}',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w700, color: color)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _slot(BuildContext context, TimeSlot slot) {
    final selected = slot == appState.slot;
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        enabled: !slot.booked,
        child: GlassCard(
          radius: 12,
          color: slot.booked
              ? AppColors.booked
              : selected
                  ? AppColors.oliveButton
                  : const Color(0x99FFFFFF),
          borderColor: selected ? AppColors.olive : AppColors.border,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 15),
          onTap: slot.booked
              ? null
              : () => appState.update(() => appState.slot = slot),
          child: Text(
            context.l(slot.label),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: slot.booked
                  ? AppColors.muted
                  : selected
                      ? Colors.white
                      : AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: appState,
        builder: (context, _) => AppPage(
          title: context.t('Select a slot', 'اختار الميعاد'),
          showBack: true,
          bottom: AppButton(context.t('Create match', 'اعمل ماتش'),
              onPressed: () => context.push(const CreateMatchScreen())),
          children: [
            PageHeading(
              context.l(appState.court.name),
              subtitle: context.t(
                  'Choose a day and a free slot', 'اختار اليوم وميعاد فاضي'),
            ),
            Row(
              children: [
                for (final (i, day) in mockDays.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  _day(context, day),
                ],
              ],
            ),
            const SizedBox(height: 32),
            for (var row = 0; row < mockSlots.length; row += 3) ...[
              Row(
                children: [
                  for (var i = row; i < row + 3; i++) ...[
                    if (i > row) const SizedBox(width: 8),
                    _slot(context, mockSlots[i]),
                  ],
                ],
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 8),
            Text(context.t('Grey = already booked', 'الرمادي = محجوز بالفعل'),
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 30),
            GlassCard(
              color: const Color(0x80EEF0D2),
              borderColor: const Color(0x80FFFFFF),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${context.l(appState.day.label)}${context.t(', ', '، ')}'
                    '${context.l(appState.slot.range)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.oliveDark),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    context.t(
                        '${appState.court.price} EGP, paid later at the venue',
                        '${appState.court.price} جنيه، الدفع بعدين في الملعب'),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
