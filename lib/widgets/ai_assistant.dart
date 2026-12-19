import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/models.dart';
import 'common.dart';

/// Round robot button on the home screen.
class AiButton extends StatelessWidget {
  const AiButton({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: 'PlayMate AI',
        child: GestureDetector(
          onTap: () => showDialog<void>(
            context: context,
            barrierColor: const Color(0x80000000),
            builder: (_) => const _AiSheet(),
          ),
          child: Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                  colors: [Color(0xFFDC8A1E), Color(0xFFCFC9B4)]),
              boxShadow: [
                BoxShadow(
                    color: Color(0x40000000),
                    blurRadius: 12,
                    offset: Offset(0, 4)),
              ],
            ),
            child: Image.asset('assets/images/ai_bot.png',
                excludeFromSemantics: true),
          ),
        ),
      );
}

/// PlayMate AI chat. The answers are samples until the backend is ready.
class _AiSheet extends StatefulWidget {
  const _AiSheet();

  @override
  State<_AiSheet> createState() => _AiSheetState();
}

class _AiSheetState extends State<_AiSheet> {
  final _input = TextEditingController();
  final _messages = [
    const ChatMessage(L('Want me to find a padel court tonight?',
        'أدورلك على ملعب بادل الليلة؟')),
    const ChatMessage(L('Yes, around 8pm', 'أيوه، على الساعة 8'), mine: true),
  ];

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    _input.clear();
    setState(() {
      _messages
        ..add(ChatMessage(L(text, text), mine: true))
        ..add(const ChatMessage(L(
            'Green Club has padel court 2 free at 8:00 PM.',
            'جرين كلوب عنده ملعب بادل 2 فاضي الساعة 8:00 م.')));
    });
  }

  @override
  Widget build(BuildContext context) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(44),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 341, maxHeight: 480),
              padding: const EdgeInsets.fromLTRB(22, 16, 16, 18),
              decoration: BoxDecoration(
                color: const Color(0xD9E3DECF),
                borderRadius: BorderRadius.circular(44),
                border: Border.all(color: const Color(0x99FFFFFF)),
                gradient: const RadialGradient(
                  radius: .95,
                  colors: [
                    Color(0xF2DC8A1E),
                    Color(0xE6E3C79A),
                    Color(0xE6E3DECF),
                  ],
                  stops: [0, .5, .85],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                          color: AppColors.muted,
                          borderRadius: BorderRadius.circular(2)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text('PlayMate AI',
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.olive)),
                  Text(
                    context.t('Ask me to find or book a court',
                        'اطلب مني أدور على ملعب أو أحجزه'),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: ListView(
                      children: [
                        for (final m in _messages)
                          _AiBubble(context.l(m.text), mine: m.mine),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  _inputRow(context),
                ],
              ),
            ),
          ),
        ),
      );

  Widget _inputRow(BuildContext context) => Container(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 6),
        decoration: BoxDecoration(
            color: const Color(0xD9F8F4EA),
            borderRadius: BorderRadius.circular(22)),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _input,
                onSubmitted: (_) => _send(),
                style: const TextStyle(fontSize: 13),
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 13),
                  hintText: context.t('Ask anything...', 'اسأل أي حاجة...'),
                  hintStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColors.muted),
                ),
              ),
            ),
            ValueListenableBuilder(
              valueListenable: _input,
              builder: (context, value, _) {
                final empty = value.text.trim().isEmpty;
                return IconButton.filled(
                  tooltip: empty
                      ? context.t('Voice', 'صوت')
                      : context.t('Send', 'إرسال'),
                  constraints:
                      const BoxConstraints.tightFor(width: 34, height: 34),
                  padding: EdgeInsets.zero,
                  onPressed: empty
                      ? () => context.snack(context.t(
                          'Voice is not available yet', 'الصوت لسه مش متاح'))
                      : _send,
                  icon: Icon(empty ? Icons.mic : Icons.send, size: 17),
                );
              },
            ),
          ],
        ),
      );
}

class _AiBubble extends StatelessWidget {
  final String text;
  final bool mine;
  const _AiBubble(this.text, {required this.mine});

  @override
  Widget build(BuildContext context) => Align(
        alignment: mine
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: Container(
          width: mine ? 170 : double.infinity,
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
              color: mine ? AppColors.olive : AppColors.lime,
              borderRadius: BorderRadius.circular(12)),
          child: Text(text,
              style: TextStyle(
                  fontSize: 12.5, color: mine ? Colors.white : AppColors.ink)),
        ),
      );
}
