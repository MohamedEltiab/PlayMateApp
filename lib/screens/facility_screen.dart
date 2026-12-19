import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'pick_date_time_screen.dart';

/// 08 Facility details
class FacilityScreen extends StatelessWidget {
  final Venue venue;

  const FacilityScreen(this.venue, {super.key});

  void _select(BuildContext context, Court court) {
    appState.chooseVenue(venue);
    appState.update(() => appState.court = court);
    context.push(const PickDateTimeScreen());
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppPage(
      title: context.l(venue.name),
      showBack: true,
      children: [
        PhotoBox(
            width: double.infinity,
            height: 138,
            radius: 20,
            sport: venue.sports.first),
        const SizedBox(height: 10),
        Text(context.l(venue.name), style: text.titleLarge),
        Text(
          '${context.l(venue.area)} | ${venue.rating} '
          '${context.t('(${venue.reviews} reviews)', '(${venue.reviews} تقييم)')}',
          style: text.bodySmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final tag in venue.tags) Pill(context.l(tag))],
        ),
        SectionTitle(context.t('Courts', 'الملاعب')),
        for (final court in venue.courts) ...[
          GlassCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(context.l(court.name), style: text.titleSmall),
                      const SizedBox(height: 4),
                      Text(
                          '${egp(context, court.price)} / '
                          '${context.t('hour', 'الساعة')}',
                          style: text.bodySmall),
                    ],
                  ),
                ),
                AppButton(
                  context.t('Select', 'اختار'),
                  kind: ButtonKind.olive,
                  height: 40,
                  onPressed: () => _select(context, court),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 10),
        Text(
          context.t('Hours 8:00 - 24:00', 'المواعيد 8:00 - 24:00'),
          style: const TextStyle(fontSize: 12.5, color: AppColors.muted),
        ),
      ],
    );
  }
}
