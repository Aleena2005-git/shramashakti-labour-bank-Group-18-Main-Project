import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'screens/customer/customer_login.dart';
import 'screens/customer/customer_registration.dart';
import 'screens/landing/landing_page.dart';
import 'theme/shramashakti_theme.dart';
import 'widgets/animations/branded_loader.dart';
import 'widgets/animations/motion_widgets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Shramashakti - Smart Digital Labour Bank',
    theme: buildShramashaktiTheme(),
    home: Builder(
      builder: (navigatorContext) => BrandedLoader(
        child: LandingPage(
          onLogin: () =>
              Navigator.of(navigatorContext)
                  .push(fadeSlideRoute(const CustomerLogin())),
          onRegister: () =>
              Navigator.of(navigatorContext)
                  .push(fadeSlideRoute(const CustomerRegistration())),
        ),
      ),
    ),
  );
}
