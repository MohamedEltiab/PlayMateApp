import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';

/// 17 Rate venue
class RateVenueScreen extends StatefulWidget {
  const RateVenueScreen({super.key});

  @override
  State<RateVenueScreen> createState() => _RateVenueScreenState();
}

class _RateVenueScreenState extends State<RateVenueScreen> {
  int _rating = 4;

  void _submit() {
    context.snack(context.t('Thanks for your review', 'شكراً على تقييمك'));
    appState.openTab(0);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final b = appState.booking;
    final venue = context.l(b.venue.name);
    return AppPage(
      title: context.t('Rate', 'التقييم'),
      showBack: true,
      bottom: AppButton(context.t('Submit review', 'ابعت التقييم'),
          onPressed: _submit),
      children: [
        PageHeading(
          context.t('How was $venue?', 'إيه رأيك في $venue؟'),
          subtitle: '${context.l(b.court.name)}${context.t(', ', '، ')}'
              '${context.l(b.day.label)}',
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (var i = 1; i <= 5; i++)
              Semantics(
                button: true,
                selected: i == _rating,
                label: context.t('$i of 5', '$i من 5'),
                child: GestureDetector(
                  onTap: () => setState(() => _rating = i),
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor:
                        i <= _rating ? AppColors.gold : AppColors.booked,
                    child: const Icon(Icons.star_rounded, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 30),
        AppField(
          hint: context.t('Comment (optional)', 'تعليق (اختياري)'),
          maxLines: 5,
          radius: 14,
        ),
      ],
    );
  }
}
