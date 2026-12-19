import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'search_results_screen.dart';

/// 06 Search and filters
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Sport? _sport = Sport.football;
  double _price = 300;
  final _more = <MoreFilter>{};

  Future<T?> _choose<T>(List<T> items, L Function(T) label) =>
      showModalBottomSheet<T>(
        context: context,
        builder: (sheet) => SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              for (final item in items)
                ListTile(
                  title: Text(context.l(label(item))),
                  onTap: () => Navigator.pop(sheet, item),
                ),
            ],
          ),
        ),
      );

  Future<void> _changeCity() async {
    final city = await _choose(
        [mockCity, ...mockVenues.skip(1).map((v) => v.area)], (c) => c);
    if (city != null && mounted) {
      final text = context.l(city);
      appState.update(() => appState.city = city == mockCity ? null : text);
    }
  }

  Future<void> _changeDay() async {
    final day = await _choose(mockDays, (d) => d.label);
    if (day != null) appState.update(() => appState.day = day);
  }

  Future<void> _changeSlot() async {
    final slot = await _choose(
        mockSlots.where((s) => !s.booked).toList(), (s) => s.label);
    if (slot != null) appState.update(() => appState.slot = slot);
  }

  void _show() {
    appState.update(() => appState.filters =
        SearchFilters(sport: _sport, maxPrice: _price, more: {..._more}));
    context.push(const SearchResultsScreen());
  }

  Widget _picker(String text, VoidCallback onTap) => Expanded(
        child: GlassCard(
          color: const Color(0xD9FFFFFF),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          onTap: onTap,
          child: Text(text),
        ),
      );

  @override
  Widget build(BuildContext context) => AppPage(
        title: context.t('Search', 'بحث'),
        tab: 1,
        bottom: AppButton(context.t('Show results', 'اعرض النتايج'),
            onPressed: _show),
        children: [
          GlassCard(
            color: const Color(0x99FFFFFF),
            padding: const EdgeInsetsDirectional.only(start: 18, end: 8),
            child: Row(
              children: [
                Expanded(child: Text(appState.city ?? context.l(mockCity))),
                TextButton(
                  onPressed: _changeCity,
                  child: Text(context.t('Change', 'تغيير'),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
          SectionTitle(context.t('Sport', 'الرياضة')),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final sport in Sport.values)
                AppChip(
                  context.l(sport.label),
                  selected: sport == _sport,
                  onTap: () =>
                      setState(() => _sport = sport == _sport ? null : sport),
                ),
            ],
          ),
          SectionTitle(context.t('Date and time', 'اليوم والساعة')),
          Row(
            children: [
              _picker(context.l(appState.day.label), _changeDay),
              const SizedBox(width: 14),
              _picker(context.l(appState.slot.label), _changeSlot),
            ],
          ),
          SectionTitle(context.t('Price per hour', 'سعر الساعة')),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 6,
              activeTickMarkColor: Colors.transparent,
              inactiveTickMarkColor: Colors.transparent,
              activeTrackColor: AppColors.olive,
              inactiveTrackColor: AppColors.lime,
              thumbColor: AppColors.olive,
              overlayShape: SliderComponentShape.noOverlay,
            ),
            child: Slider(
              value: _price,
              min: 100,
              max: 400,
              divisions: 30,
              label: egp(context, _price.round()),
              onChanged: (value) => setState(() => _price = value),
            ),
          ),
          const SizedBox(height: 4),
          DefaultTextStyle.merge(
            style: const TextStyle(fontSize: 12.5, color: AppColors.muted),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(egp(context, 100)), Text(egp(context, 400))],
            ),
          ),
          SectionTitle(context.t('More filters', 'فلاتر تانية')),
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: [
              for (final filter in MoreFilter.values)
                AppChip(
                  context.l(filter.label),
                  selected: _more.contains(filter),
                  onTap: () => setState(() {
                    if (!_more.remove(filter)) _more.add(filter);
                  }),
                ),
            ],
          ),
          const SizedBox(height: 22),
          Text(context.t('Sort: Distance', 'الترتيب: الأقرب'),
              style: Theme.of(context).textTheme.bodySmall),
        ],
      );
}
