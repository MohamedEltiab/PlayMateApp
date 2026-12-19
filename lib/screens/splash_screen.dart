import 'dart:async';

import 'package:flutter/material.dart';

import '../core/l10n.dart';
import '../core/theme.dart';
import '../widgets/common.dart';
import 'auth_screens.dart';

/// 01 Splash
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2),
        () => context.replaceAll(const SignInScreen()));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.olive,
        body: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: Image.asset('assets/images/badge.png',
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                  opacity: const AlwaysStoppedAnimation(.3)),
            ),
            Align(
              alignment: const Alignment(0, -.1),
              child: Container(
                width: 300,
                height: 400,
                padding:
                    const EdgeInsets.symmetric(horizontal: 36, vertical: 32),
                decoration: BoxDecoration(
                  color: const Color(0x4DFFFFFF),
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(color: const Color(0x80FFFFFF)),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: const Alignment(0, -.15),
                      child: Container(
                        width: 190,
                        height: 190,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                              colors: [AppColors.gold, Color(0x00F2BC57)]),
                        ),
                      ),
                    ),
                    Image.asset('assets/images/logo.png',
                        semanticLabel: 'PlayMate'),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 56,
              child: Text(
                context.t('Checking your session...', 'ثواني وندخلك...'),
                style: const TextStyle(fontSize: 12.5, color: Colors.white),
              ),
            ),
          ],
        ),
      );
}
