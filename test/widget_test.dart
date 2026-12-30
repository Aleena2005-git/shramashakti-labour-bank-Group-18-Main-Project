import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shramashakti/main.dart';
import 'package:shramashakti/screens/customer/customer_login.dart';
import 'package:shramashakti/screens/customer/customer_registration.dart';
import 'package:shramashakti/screens/customer/forgot_password.dart';
import 'package:shramashakti/theme/shramashakti_theme.dart';
import 'package:shramashakti/widgets/role_overview.dart';

void main() {
  testWidgets('landing page shows the customer welcome actions', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 2));

    expect(find.textContaining('Where skills meet'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Customer login'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/happy_customer.png',
      ),
      findsAtLeastNWidgets(1),
    );
  });

  testWidgets('landing sections fit a mobile viewport', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.dragUntilVisible(
      find.text('HOW IT WORKS'),
      find.byType(CustomScrollView),
      const Offset(0, -600),
    );
    await tester.pump(const Duration(milliseconds: 700));

    expect(find.text('HOW IT WORKS'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('landing hero fits a wide web viewport', (tester) async {
    tester.view.physicalSize = const Size(1365, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('About'), findsOneWidget);
    expect(find.text('Join the network'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('customer registration validates required profile fields', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildShramashaktiTheme(),
        home: const CustomerRegistration(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    await tester.ensureVisible(find.text('CREATE ACCOUNT'));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.text('CREATE ACCOUNT'));
    await tester.pump();

    expect(find.text('Name is required.'), findsOneWidget);
    expect(find.text('Email is required.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('login links to password reset and validates its email', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: buildShramashaktiTheme(), home: const CustomerLogin()),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('LOG IN'));
    await tester.pump();
    expect(find.text('Enter your email.'), findsOneWidget);

    await tester.tap(find.text('Forgot password?'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Reset your password'), findsOneWidget);
    await tester.tap(find.text('SEND RESET LINK'));
    await tester.pump();
    expect(find.text('Enter your email.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('reset screen renders directly for an existing email', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildShramashaktiTheme(),
        home: const ForgotPassword(initialEmail: 'customer@example.com'),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Reset your password'), findsOneWidget);
    expect(
      tester.widget<TextFormField>(find.byType(TextFormField)).controller!.text,
      'customer@example.com',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('role overview renders the customer and worker illustrations', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildShramashaktiTheme(),
        home: const Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: RoleOverview(),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Every role has a purpose'), findsOneWidget);
    expect(find.text('Find skilled help'), findsOneWidget);
    expect(find.text('Showcase your skills'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/construction_team.jpg',
      ),
      findsAtLeastNWidgets(1),
    );
    expect(tester.takeException(), isNull);
  });
}
