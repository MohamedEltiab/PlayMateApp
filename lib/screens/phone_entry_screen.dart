import 'package:flutter/material.dart';

import '../core/l10n.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'auth_screens.dart';

/// 02 Phone entry
class PhoneEntryScreen extends StatefulWidget {
  const PhoneEntryScreen({super.key});

  @override
  State<PhoneEntryScreen> createState() => _PhoneEntryScreenState();
}

class _PhoneEntryScreenState extends State<PhoneEntryScreen> {
  final _phone = TextEditingController();
  bool _error = false;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _submit() {
    final ok = isValidPhone(_phone.text);
    setState(() => _error = !ok);
    if (ok) context.push(OtpScreen(phone: _phone.text));
  }

  @override
  Widget build(BuildContext context) => AppPage(
        title: context.t('Sign in', 'تسجيل الدخول'),
        showBack: true,
        headerAction: const LanguageButton(),
        children: [
          AuthHeading(
            context.t('Welcome to PlayMate', 'أهلاً بك في PlayMate'),
            context.t(
                'Sign in with your phone number', 'سجّل الدخول برقم موبايلك'),
          ),
          AppField(
            label: context.t('Phone number', 'رقم الموبايل'),
            hint: phoneHint,
            controller: _phone,
            phone: true,
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 10),
          Text(
            context.t('We send a one-time code by SMS.',
                'هنبعتلك كود لمرة واحدة برسالة SMS.'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 28),
          AppButton(context.t('Send code', 'ابعت الكود'), onPressed: _submit),
          ErrorNote(_error
              ? context.t('Error: invalid number', 'خطأ: الرقم غير صحيح')
              : null),
        ],
      );
}
