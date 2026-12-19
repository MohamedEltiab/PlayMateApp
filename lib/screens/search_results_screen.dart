import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'facility_screen.dart';

/// 07 Results, as a list or on the map
class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  bool _map = false;

  Widget _toggle(String label, bool map) {
    final selected = _map == map;
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: GlassCard(
          radius: 18,
          padding: const EdgeInsets.symmetric(vertical: 8),
          color: selected ? AppColors.oliveButton : const Color(0xF2FFFFFF),
          borderColor: selected ? AppColors.olive : Colors.white,
          onTap: () => setState(() => _map = map),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppColors.ink),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final venues = appState.filters.apply(mockVenues);
    return AppPage(
      title: context.t('Results', 'النتايج'),
      showBack: true,
      tab: 1,
      children: [
        Row(
          children: [
            _toggle(context.t('List', 'قائمة'), false),
            const SizedBox(width: 14),
            _toggle(context.t('Map', 'خريطة'), true),
          ],
        ),
        const SizedBox(height: 22),
        if (_map)
          const _VenueMap()
        else if (venues.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 60),
            child: Text(
              context.t(
                  'No venues match your search', 'مفيش ملاعب مطابقة لبحثك'),
              textAlign: TextAlign.center,
            ),
          )
        else
          for (final venue in venues) ...[
            _VenueCard(venue),
            const SizedBox(height: 14),
          ],
      ],
    );
  }
}

class _VenueCard extends StatelessWidget {
  final Venue venue;
  const _VenueCard(this.venue);

  @override
  Widget build(BuildContext context) => GlassCard(
        color: const Color(0xA6FFFFFF),
        padding: const EdgeInsets.all(12),
        onTap: () => context.push(FacilityScreen(venue)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PhotoBox(
                width: double.infinity, height: 52, sport: venue.sports.first),
            const SizedBox(height: 7),
            Text(context.l(venue.name),
                style: Theme.of(context).textTheme.titleSmall),
            Row(
              children: [
                Expanded(
                  child: Text(venueInfo(context, venue),
                      style: Theme.of(context).textTheme.bodySmall),
                ),
                for (final time in venue.freeTimes)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8),
                    child: Pill(time),
                  ),
              ],
            ),
          ],
        ),
      );
}

/// Map picture from the design. The pins are part of the picture, so each
/// venue only gets a tap area over its pin.
class _VenueMap extends StatelessWidget {
  const _VenueMap();

  @override
  Widget build(BuildContext context) => GlassCard(
        radius: 26,
        color: const Color(0xD9FFFFFF),
        padding: const EdgeInsets.all(14),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: AspectRatio(
            aspectRatio: 1074 / 1440,
            child: LayoutBuilder(
              builder: (context, box) => Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset('assets/images/map.png',
                        fit: BoxFit.cover, excludeFromSemantics: true),
                  ),
                  for (final venue in mockVenues)
                    Positioned(
                      left: venue.mapX * box.maxWidth - 24,
                      top: venue.mapY * box.maxHeight - 44,
                      width: 48,
                      height: 48,
                      child: Tooltip(
                        message: context.l(venue.name),
                        child: InkWell(
                          onTap: () => context.push(FacilityScreen(venue)),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
}
