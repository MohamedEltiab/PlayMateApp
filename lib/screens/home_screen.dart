import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../widgets/ai_assistant.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'facility_screen.dart';
import 'pay_at_venue_screen.dart';
import 'search_results_screen.dart';

/// 05 Home
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _search(BuildContext context, SearchFilters filters) {
    appState.update(() => appState.filters = filters);
    context.push(const SearchResultsScreen());
  }

  @override
  Widget build(BuildContext context) {
    final name =
        appState.name?.split(' ').first ?? context.l(mockUserFirstName);
    return AppPage(
      title: '',
      tab: 0,
      glowAtEnd: true,
      floating: const AiButton(),
      children: [
        Text(context.t('Good evening, $name', 'مساء الخير يا $name'),
            style: Theme.of(context).textTheme.bodySmall),
        Text(context.t('Find your court', 'اختار ملعبك'),
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        AppField(
          hint: context.t(
              'Search venue, area or sport', 'ابحث عن ملعب أو منطقة أو رياضة'),
          radius: 14,
          onSubmitted: (text) => _search(context, SearchFilters(query: text)),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final sport in Sport.values)
              AppChip(
                context.l(sport.label),
                selected: sport == Sport.football,
                onTap: () => _search(context, SearchFilters(sport: sport)),
              ),
          ],
        ),
        SectionTitle(context.t('Next match', 'ماتشك الجاي')),
        _NextMatch(appState.booking),
        SectionTitle(context.t('Venues near you', 'ملاعب قريبة منك')),
        for (final venue in mockVenues.take(3)) ...[
          _VenueRow(venue),
          const SizedBox(height: 12),
        ],
        // Keeps the last card clear of the assistant button.
        const SizedBox(height: 48),
      ],
    );
  }
}

class _NextMatch extends StatelessWidget {
  final Booking booking;
  const _NextMatch(this.booking);

  @override
  Widget build(BuildContext context) {
    final b = booking;
    const small = TextStyle(fontSize: 12.5, color: Colors.white);
    return GlassCard(
      radius: 18,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(20, 13, 16, 16),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF9AAB4C), Color(0xFF71813A)],
      ),
      onTap: () => context.push(const PayAtVenueScreen()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                    '${context.l(b.day.label)}${context.t(', ', '، ')}'
                    '${context.l(b.slot.label)}',
                    style: small),
              ),
              if (b.day == mockDays[1])
                Pill(context.t('Tonight', 'الليلة'),
                    color: AppColors.gold, textColor: AppColors.goldText),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${context.l(b.court.name)}${context.t(', ', '، ')}'
            '${context.l(b.venue.name)}',
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            appState.paid
                ? context.t('3 of 4 confirmed · Paid', '3 من 4 وافقوا · مدفوع')
                : context.t('3 of 4 confirmed · Pay at the venue',
                    '3 من 4 وافقوا · الدفع في الملعب'),
            style: small,
          ),
        ],
      ),
    );
  }
}

class _VenueRow extends StatelessWidget {
  final Venue venue;
  const _VenueRow(this.venue);

  @override
  Widget build(BuildContext context) => GlassCard(
        padding: const EdgeInsets.all(11),
        onTap: () => context.push(FacilityScreen(venue)),
        child: Row(
          children: [
            PhotoBox(width: 64, height: 64, sport: venue.sports.first),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l(venue.name),
                      style: Theme.of(context).textTheme.titleSmall),
                  Text(venueInfo(context, venue),
                      style: Theme.of(context).textTheme.bodySmall),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Pill(context.t('From EGP ${venue.priceFrom}',
                        'من ${venue.priceFrom} جنيه')),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
