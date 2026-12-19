import 'dart:async';

import 'package:flutter/material.dart';

import '../core/l10n.dart';
import '../core/theme.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'main_shell.dart';
import 'phone_entry_screen.dart';
import 'profile_setup_screen.dart';

const phoneHint = '+20 10 0000 0000';

bool isValidPhone(String text) =>
    text.replaceAll(RegExp(r'\D'), '').length >= 10;

/// Keeps a phone number left to right inside Arabic text.
String ltr(String text) => '\u202A$text\u202C';

/// 19 Sign in (password)
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool _error = false;

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (isValidPhone(_phone.text) && _password.text.isNotEmpty) {
      context.replaceAll(const MainShell());
    } else {
      setState(() => _error = true);
    }
  }

  @override
  Widget build(BuildContext context) => AppPage(
        title: context.t('Sign in', 'تسجيل الدخول'),
        authStyle: true,
        headerAction: const LanguageButton(),
        children: [
          AuthHeading(
            context.t('Welcome back', 'أهلاً بيك تاني'),
            context.t('Sign in with your phone number and password',
                'سجّل الدخول برقم موبايلك والباسورد'),
          ),
          AppField(
            label: context.t('Phone number', 'رقم الموبايل'),
            hint: phoneHint,
            controller: _phone,
            phone: true,
          ),
          const SizedBox(height: 18),
          AppField(
            label: context.t('Password', 'الباسورد'),
            hint: '••••••••',
            controller: _password,
            obscure: true,
            onSubmitted: (_) => _submit(),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () => context.push(const ForgotPasswordScreen()),
              child: Text(
                context.t('Forgot password?', 'نسيت الباسورد؟'),
                style: const TextStyle(
                    fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(height: 2),
          AppButton(context.t('Sign in', 'دخول'), onPressed: _submit),
          ErrorNote(_error
              ? context.t('Error: wrong phone or password',
                  'خطأ: الرقم أو الباسورد غلط')
              : null),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => context.push(const PhoneEntryScreen()),
            child: Text(context.t('New to PlayMate? Create an account',
                'أول مرة معانا؟ اعمل حساب')),
          ),
        ],
      );
}

/// 21 Forgot password
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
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
    if (ok) context.push(OtpScreen(phone: _phone.text, reset: true));
  }

  @override
  Widget build(BuildContext context) => AppPage(
        title: context.t('Reset password', 'استعادة الباسورد'),
        showBack: true,
        authStyle: true,
        children: [
          AuthHeading(
            context.t('Forgot your password?', 'نسيت الباسورد؟'),
            context.t('Enter your phone number and we send a code',
                'اكتب رقم موبايلك وهنبعتلك كود'),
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
              ? context.t('Error: no account with this number',
                  'خطأ: مفيش حساب بالرقم ده')
              : null),
        ],
      );
}

/// 03 OTP verification, and 22 Reset code when [reset] is true.
class OtpScreen extends StatefulWidget {
  final String phone;
  final bool reset;

  const OtpScreen({super.key, required this.phone, this.reset = false});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _code = TextEditingController();
  Timer? _timer;
  int _seconds = 42;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _seconds = 42;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _seconds--);
      if (_seconds == 0) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    super.dispose();
  }

  void _verify() {
    final ok = _code.text.length == 4;
    setState(() => _error = !ok);
    if (ok) context.push(PasswordScreen(reset: widget.reset));
  }

  @override
  Widget build(BuildContext context) {
    final time = '00:${_seconds.toString().padLeft(2, '0')}';
    return AppPage(
      title: widget.reset
          ? context.t('Reset password', 'استعادة الباسورد')
          : context.t('Verify', 'تأكيد الرقم'),
      showBack: true,
      authStyle: widget.reset,
      children: [
        AuthHeading(
          context.t('Enter the code', 'اكتب الكود'),
          context.t(
              'Sent to ${widget.phone}', 'اتبعت على ${ltr(widget.phone)}'),
        ),
        OtpField(controller: _code),
        const SizedBox(height: 40),
        AppButton(context.t('Verify', 'تأكيد'), onPressed: _verify),
        const SizedBox(height: 4),
        TextButton(
          onPressed: _seconds > 0 ? null : () => setState(_startTimer),
          style: TextButton.styleFrom(disabledForegroundColor: AppColors.muted),
          child: Text(_seconds > 0
              ? context.t('Resend code in $time', 'هيتبعت كود تاني في $time')
              : context.t('Resend code', 'ابعت الكود تاني')),
        ),
        ErrorNote(_error
            ? context.t(
                'Error: wrong or expired code', 'خطأ: الكود غلط أو انتهى وقته')
            : null),
      ],
    );
  }
}

/// 20 Choose a password, and 23 New password when [reset] is true.
class PasswordScreen extends StatefulWidget {
  final bool reset;

  const PasswordScreen({super.key, this.reset = false});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _error = false;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _save() {
    final text = _password.text;
    final ok = text.length >= 8 &&
        text.contains(RegExp(r'[0-9٠-٩]')) &&
        text == _confirm.text;
    if (!ok) {
      setState(() => _error = true);
    } else if (widget.reset) {
      context.replaceAll(const SignInScreen());
    } else {
      context.replaceAll(const ProfileSetupScreen());
    }
  }

  @override
  Widget build(BuildContext context) => AppPage(
        title: widget.reset
            ? context.t('Reset password', 'استعادة الباسورد')
            : context.t('Create password', 'اختيار باسورد'),
        showBack: true,
        authStyle: true,
        children: [
          if (widget.reset)
            AuthHeading(
              context.t('New password', 'باسورد جديد'),
              context.t('Choose a new password for your account',
                  'اختار باسورد جديد لحسابك'),
            )
          else
            AuthHeading(
              context.t('Choose a password', 'اختار باسورد'),
              context.t('One more step and you are in', 'خطوة واحدة وتكون جوه'),
            ),
          AppField(
            label: widget.reset
                ? context.t('New password', 'الباسورد الجديد')
                : context.t('Password', 'الباسورد'),
            hint: '••••••••',
            controller: _password,
            obscure: true,
          ),
          const SizedBox(height: 18),
          AppField(
            label: context.t('Confirm password', 'تأكيد الباسورد'),
            hint: '••••••••',
            controller: _confirm,
            obscure: true,
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: 14),
          Text(
            context.t('At least 8 characters, including one number',
                '٨ حروف على الأقل، وفيهم رقم'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          AppButton(context.t('Save password', 'حفظ الباسورد'),
              onPressed: _save),
          ErrorNote(_error
              ? context.t('Error: too short / passwords do not match',
                  'خطأ: الباسورد قصير أو مش متطابق')
              : null),
        ],
      );
}

/// Large title and one line of text at the top of the sign-in screens.
class AuthHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeading(this.title, this.subtitle, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 6),
            Text(subtitle, style: const TextStyle(color: AppColors.muted)),
          ],
        ),
      );
}
