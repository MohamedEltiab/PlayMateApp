import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'review_confirm_screen.dart';

/// 10 Invite players
class CreateMatchScreen extends StatefulWidget {
  const CreateMatchScreen({super.key});

  @override
  State<CreateMatchScreen> createState() => _CreateMatchScreenState();
}

class _CreateMatchScreenState extends State<CreateMatchScreen> {
  bool _open = true;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final comma = context.t(', ', '، ');
    final sport = context.l(appState.venue.sports.first.label);
    final players = mockPlayers.where(
        (p) => context.l(p.name).toLowerCase().contains(_query.toLowerCase()));
    return AppPage(
      title: context.t('Create match', 'اعمل ماتش'),
      showBack: true,
      bottom: AppButton(
        context.t('Send invites', 'ابعت الدعوات'),
        kind: ButtonKind.olive,
        onPressed: () => context.push(const ReviewConfirmScreen()),
      ),
      children: [
        GlassCard(
          color: const Color(0x99FFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.t('$sport, 2 vs 2', '$sport، 2 ضد 2'),
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, color: AppColors.oliveDark)),
              const SizedBox(height: 5),
              Text(
                  context.t('Target players 4 | Minimum 4',
                      'عدد اللاعبين 4 | الحد الأدنى 4'),
                  style: text.bodySmall),
              const SizedBox(height: 3),
              Text(
                  [
                    context.l(appState.day.label),
                    context.l(appState.slot.label),
                    context.l(appState.venue.name),
                  ].join(comma),
                  style: text.bodySmall),
            ],
          ),
        ),
        SectionTitle(context.t('Invite players', 'اعزم لاعيبة')),
        AppField(
          hint: context.t('Search by name', 'ابحث بالاسم'),
          onChanged: (value) => setState(() => _query = value.trim()),
        ),
        const SizedBox(height: 14),
        for (final player in players) ...[
          GlassCard(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                InitialAvatar(context.l(player.name)),
                const SizedBox(width: 12),
                Expanded(
                    child:
                        Text(context.l(player.name), style: text.titleSmall)),
                player.accepted
                    ? Pill(context.t('Accepted', 'وافق'))
                    : Pill(context.t('Pending', 'مستني'),
                        color: AppColors.goldSoft,
                        textColor: AppColors.goldText),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 12),
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.t('Open Match', 'ماتش مفتوح'),
                        style: text.titleSmall),
                    Text(
                        context.t('Let others join missing spots',
                            'خلي غيرك يكمل الأماكن الناقصة'),
                        style: text.bodySmall),
                  ],
                ),
              ),
              Switch(
                value: _open,
                activeColor: Colors.white,
                activeTrackColor: AppColors.olive,
                onChanged: (value) => setState(() => _open = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          context.t('Reply deadline: 2 hours | pending invites are not counted',
              'مهلة الرد: ساعتين | الدعوات المعلقة مش محسوبة'),
          style: text.bodySmall,
        ),
      ],
    );
  }
}
