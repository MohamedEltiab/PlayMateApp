import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'rate_venue_screen.dart';

/// 13 Pay in the app at the venue
class PayAtVenueScreen extends StatefulWidget {
  const PayAtVenueScreen({super.key});

  @override
  State<PayAtVenueScreen> createState() => _PayAtVenueScreenState();
}

class _PayAtVenueScreenState extends State<PayAtVenueScreen> {
  static const _methods = [
    L('Card', 'كارت'),
    L('Wallet', 'محفظة'),
    L('Other', 'أخرى'),
  ];
  int _method = 0;

  void _pay() {
    appState.update(() => appState.paid = true);
    Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const RateVenueScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final b = appState.booking;
    final text = Theme.of(context).textTheme;
    final share = egp(context, (b.court.price / 4).ceil());
    return AppPage(
      title: context.t('Pay', 'الدفع'),
      showBack: true,
      bottom: appState.paid
          ? AppButton(context.t('Rate the venue', 'قيّم الملعب'),
              onPressed: () => context.push(const RateVenueScreen()))
          : AppButton(context.t('Pay $share', 'ادفع $share'), onPressed: _pay),
      children: [
        PageHeading(
          context.t('You are at the venue', 'إنت في الملعب'),
          subtitle: context.t(
              'Pay your share inside the app', 'ادفع نصيبك من التطبيق'),
        ),
        GlassCard(
          color: const Color(0x99FFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  '${context.l(b.court.name)}${context.t(', ', '، ')}'
                  '${context.l(b.venue.name)}',
                  style: text.titleSmall),
              const SizedBox(height: 6),
              Text(
                  context.t('Total ${egp(context, b.court.price)} | 4 players',
                      'الإجمالي ${egp(context, b.court.price)} | 4 لاعبين'),
                  style: text.bodySmall),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(context.t('Your share', 'نصيبك'),
                        style: const TextStyle(color: AppColors.muted)),
                  ),
                  if (appState.paid) ...[
                    Pill(context.t('Paid', 'مدفوع')),
                    const SizedBox(width: 10),
                  ],
                  Text(share,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w700)),
                ],
              ),
            ],
          ),
        ),
        SectionTitle(context.t('Payment method', 'طريقة الدفع')),
        for (final (i, method) in _methods.indexed) ...[
          Semantics(
            inMutuallyExclusiveGroup: true,
            checked: i == _method,
            child: GlassCard(
              radius: 12,
              color: i == _method
                  ? const Color(0xB3FFFFFF)
                  : const Color(0x66FFFFFF),
              borderColor: i == _method ? AppColors.olive : AppColors.border,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              onTap: () => setState(() => _method = i),
              child: SizedBox(
                width: double.infinity,
                child: Text(context.l(method), style: text.titleSmall),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
