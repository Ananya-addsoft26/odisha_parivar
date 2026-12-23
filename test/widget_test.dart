import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:odisha_paribar_mobile_app/controllers/auth_controller.dart';
import 'package:odisha_paribar_mobile_app/controllers/theme_controller.dart';
import 'package:odisha_paribar_mobile_app/controllers/welcome_controller.dart';
import 'package:odisha_paribar_mobile_app/launcher/app_flavor.dart';
import 'package:odisha_paribar_mobile_app/launcher/http_init.dart';
import 'package:odisha_paribar_mobile_app/launcher/main_app.dart';
import 'package:odisha_paribar_mobile_app/services/auth_service.dart';
import 'package:odisha_paribar_mobile_app/services/exception_handler_service.dart';
import 'package:odisha_paribar_mobile_app/services/logger_service.dart';
import 'package:odisha_paribar_mobile_app/services/secure_storage_service.dart';
import 'package:odisha_paribar_mobile_app/view/pages/home_page.dart';
import 'package:odisha_paribar_mobile_app/view/pages/login_page.dart';
import 'package:odisha_paribar_mobile_app/view/pages/signup_page.dart';
import 'package:odisha_paribar_mobile_app/view/pages/splash_page.dart';

void main() {
  setUp(() {
    Get.testMode = true;
    AppFlavor.setFlavor(FlavorEnvironment.development);
    Get.put<LoggerService>(LoggerService(), permanent: true);
    Get.put<ExceptionHandlerService>(ExceptionHandlerService(), permanent: true);
    Get.put<SecureStorageService>(SecureStorageService(), permanent: true);
    Get.put<AuthService>(AuthService(), permanent: true);
    Get.put<ThemeController>(ThemeController(), permanent: true);
    Get.put<AuthController>(AuthController(), permanent: true);
    initDio();
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets(
      'SplashPage displays reference Odisha Paribar branding and navigates to LoginPage',
      (WidgetTester tester) async {
    Get.put<WelcomeController>(
      WelcomeController(splashDuration: const Duration(milliseconds: 200)),
    );

    await tester.pumpWidget(const MainApp());
    await tester.pump();

    expect(find.byType(SplashPage), findsOneWidget);
    expect(find.text('Odisha Paribar'), findsOneWidget);
    expect(find.text('ଓଡ଼ିଶା ପରିବାର'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);

    // Switch to Odia
    await tester.tap(find.text('ଓଡ଼ିଆ'));
    await tester.pumpAndSettle();
    expect(find.text('ସ୍ୱାଗତମ୍'), findsOneWidget);

    // Switch to Hindi
    await tester.tap(find.text('हिंदी'));
    await tester.pumpAndSettle();
    expect(find.text('पुनः स्वागत है'), findsOneWidget);

    // Switch back to English
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets(
      'LoginPage authenticates in dev mode, navigates to HomePage, and logs out',
      (WidgetTester tester) async {
    Get.put<WelcomeController>(
      WelcomeController(splashDuration: const Duration(milliseconds: 50)),
    );

    await tester.pumpWidget(const MainApp());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'santosh.nayak@example.com');
    await tester.enterText(fields.at(1), 'secret123');

    final loginBtn = find.text('LOGIN');
    await tester.ensureVisible(loginBtn);
    await tester.tap(loginBtn);
    await tester.pump(const Duration(milliseconds: 550));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('Approved Member'), findsOneWidget);
    expect(find.text('Welcome, Santosh Nayak'), findsOneWidget);

    // Switch to Profile tab and Sign Out
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    final signOutBtn = find.text('Sign Out');
    await tester.ensureVisible(signOutBtn);
    await tester.tap(signOutBtn);
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets(
      'LoginPage opens SignupPage and HomePage guest flow with working navigation tabs',
      (WidgetTester tester) async {
    Get.put<WelcomeController>(
      WelcomeController(splashDuration: const Duration(milliseconds: 50)),
    );

    await tester.pumpWidget(const MainApp());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);

    // Navigate to SignupPage via Register now
    final registerBtn = find.text('Register now');
    await tester.ensureVisible(registerBtn);
    await tester.tap(registerBtn);
    await tester.pumpAndSettle();

    expect(find.byType(SignupPage), findsOneWidget);
    expect(find.text('Join Odisha Paribar'), findsOneWidget);
    expect(find.text('Odia Association'), findsOneWidget);

    // Switch registration category to Odia Association
    await tester.tap(find.text('Odia Association'));
    await tester.pumpAndSettle();
    expect(find.text('Organisation / Trust Name *'), findsOneWidget);

    // Return back to LoginPage
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);

    // Explore Public Portal -> HomePage
    final guestBtn = find.text('Visit public portal');
    await tester.ensureVisible(guestBtn);
    await tester.tap(guestBtn);
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('Public Access Mode'), findsOneWidget);
    expect(find.text('Portal Services'), findsOneWidget);

    // Switch to Directory tab
    await tester.tap(find.text('Directory'));
    await tester.pumpAndSettle();
    expect(find.text('Global Odia Directory'), findsOneWidget);
  });
}
