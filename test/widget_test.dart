import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled5/core/app_state.dart';
import 'package:untitled5/main.dart';

void main() {
  setUp(() {
    appState.signOut();
    appState.locale = const Locale('en');
  });

  Future<void> start(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const PlayMateApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String text) async {
    final target = find.text(text).hitTestable().last;
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<void> signIn(WidgetTester tester) async {
    await tester.enterText(find.byType(TextField).at(0), '01000000000');
    await tester.enterText(find.byType(TextField).at(1), 'secret123');
    await tap(tester, 'Sign in');
    expect(find.text('Find your court'), findsOneWidget);
  }

  testWidgets('creating an account leads to the home screen', (tester) async {
    await start(tester);
    await tap(tester, 'New to PlayMate? Create an account');
    await tap(tester, 'Send code');
    expect(find.text('Error: invalid number'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '01000000000');
    await tap(tester, 'Send code');
    await tester.enterText(find.byType(TextField), '4721');
    await tap(tester, 'Verify');

    await tester.enterText(find.byType(TextField).at(0), 'secret123');
    await tester.enterText(find.byType(TextField).at(1), 'other1234');
    await tap(tester, 'Save password');
    expect(find.textContaining('do not match'), findsOneWidget);
    await tester.enterText(find.byType(TextField).at(1), 'secret123');
    await tap(tester, 'Save password');

    await tester.enterText(find.byType(TextField).at(0), 'Sara Ali');
    await tester.enterText(find.byType(TextField).at(1), 'Giza');
    await tap(tester, 'Continue');
    expect(find.text('Good evening, Sara'), findsOneWidget);
  });

  testWidgets('resetting the password returns to sign in', (tester) async {
    await start(tester);
    await tap(tester, 'Forgot password?');
    await tester.enterText(find.byType(TextField), '01000000000');
    await tap(tester, 'Send code');
    await tester.enterText(find.byType(TextField), '4721');
    await tap(tester, 'Verify');
    await tester.enterText(find.byType(TextField).at(0), 'secret123');
    await tester.enterText(find.byType(TextField).at(1), 'secret123');
    await tap(tester, 'Save password');
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('booking a court, paying and rating', (tester) async {
    await start(tester);
    await signIn(tester);
    await tap(tester, 'Search');
    await tap(tester, 'Show results');
    expect(find.text('Nile Sports Hub'), findsOneWidget);
    expect(find.text('Green Club'), findsNothing);

    await tap(tester, 'Nile Sports Hub');
    await tap(tester, 'Select');
    await tap(tester, 'Fri');
    await tap(tester, '10:00 PM'); // already booked, must not be selectable
    expect(find.textContaining('Fri 6 Dec, 8:00 PM - 9:00 PM'), findsOneWidget);
    await tap(tester, '9:00 PM');
    await tap(tester, 'Create match');
    await tap(tester, 'Send invites');
    expect(find.text('Football pitch 2'), findsOneWidget);
    await tap(tester, 'Confirm booking');
    await tap(tester, 'Open booking');
    await tap(tester, 'Pay 60 EGP');
    await tap(tester, 'Submit review');

    expect(find.text('Football pitch 2, Nile Sports Hub'), findsOneWidget);
    expect(find.text('3 of 4 confirmed · Paid'), findsOneWidget);
  });

  testWidgets('tabs, language switch and log out', (tester) async {
    await start(tester);
    await signIn(tester);
    await tap(tester, 'Matches');
    expect(find.text('Invitation from Ahmed'), findsOneWidget);
    await tap(tester, 'Yes');
    expect(find.text('Accepted'), findsOneWidget);

    await tap(tester, 'Chat');
    await tester.enterText(find.byType(TextField), 'On my way');
    await tester.tap(find.byTooltip('Send'));
    await tester.pumpAndSettle();
    expect(find.text('On my way'), findsOneWidget);

    await tap(tester, 'Profile');
    await tap(tester, 'Settings');
    await tap(tester, 'Language');
    expect(find.text('الإعدادات'), findsWidgets);
    await tap(tester, 'تسجيل الخروج');
    expect(find.text('أهلاً بيك تاني'), findsOneWidget);
  });

  testWidgets('assistant opens and answers', (tester) async {
    await start(tester);
    await signIn(tester);
    await tester.tap(find.bySemanticsLabel('PlayMate AI'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Padel tonight');
    await tester.pump();
    await tester.tap(find.byTooltip('Send'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Green Club has padel'), findsOneWidget);
  });
}
