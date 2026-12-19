import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';

/// 15 Chat (one to one)
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    _input.clear();
    appState.update(
        () => appState.chat.add(ChatMessage(L(text, text), mine: true)));
  }

  @override
  Widget build(BuildContext context) {
    final friend = context.l(mockPlayers[1].name);
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) => AppPage(
        title: context.t('Chat', 'الشات'),
        showBack: true,
        onBack: () => appState.openTab(0),
        tab: 3,
        bottom: Row(
          children: [
            Expanded(
              child: AppField(
                hint: context.t('Message', 'رسالة'),
                controller: _input,
                radius: 24,
                onSubmitted: (_) => _send(),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              tooltip: context.t('Send', 'إرسال'),
              style: IconButton.styleFrom(
                  backgroundColor: AppColors.orangeButton,
                  fixedSize: const Size(48, 48)),
              onPressed: _send,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        children: [
          Row(
            children: [
              const SizedBox(width: 10),
              InitialAvatar(friend, radius: 18),
              const SizedBox(width: 11),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(friend, style: Theme.of(context).textTheme.titleSmall),
                  Text(context.t('online', 'متصل'),
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.olive)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          for (final m in appState.chat)
            Align(
              alignment: m.mine
                  ? AlignmentDirectional.centerEnd
                  : AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 270),
                  child: GlassCard(
                    radius: 14,
                    color: m.mine
                        ? AppColors.oliveButton
                        : const Color(0x99FFFFFF),
                    borderColor: m.mine ? Colors.transparent : AppColors.border,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Text(context.l(m.text),
                        style: TextStyle(
                            fontSize: 13,
                            color: m.mine ? Colors.white : AppColors.ink)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
