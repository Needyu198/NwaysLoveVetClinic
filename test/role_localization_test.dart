import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:senior_project/doctor/doctor_portal.dart';
import 'package:senior_project/l10n/app_localization.dart';
import 'package:senior_project/main.dart';
import 'package:senior_project/staff/staff_portal.dart';
import 'package:senior_project/system_admin/system_admin_portal.dart';

Widget _localizedApp(Widget home) => AnimatedBuilder(
  animation: LocaleSettings.instance,
  builder: (context, _) => MaterialApp(
    locale: LocaleSettings.instance.locale,
    supportedLocales: AppLocalization.supportedLocales,
    localizationsDelegates: const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: home,
  ),
);

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await LocaleSettings.instance.setLanguage('en');
    await LocaleSettings.instance.setLanguage('my');
  });

  testWidgets('chat assistant icon is visible on the login screen', (
    tester,
  ) async {
    await tester.pumpWidget(const NwayLoveVetClinicApp());
    await tester.pump();

    expect(
      find.byKey(const ValueKey('clinic-chat-assistant-icon')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('movable-clinic-chat-button')),
      findsOneWidget,
    );
  });

  testWidgets('staff profile can switch Myanmar to English', (tester) async {
    tester.view.physicalSize = const Size(900, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_localizedApp(const StaffPortalPage()));
    await tester.pumpAndSettle();

    expect(find.text('ပင်မစာမျက်နှာ'), findsOneWidget);
    expect(find.text('EN'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('staff-profile-tab')));
    await tester.pumpAndSettle();
    final languageSetting = find.byKey(
      const ValueKey('staff-language-setting'),
    );
    await tester.ensureVisible(languageSetting);
    expect(find.text('ဘာသာစကား'), findsOneWidget);

    await tester.tap(languageSetting);
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('English'), findsOneWidget);
    expect(LocaleSettings.instance.locale.languageCode, 'en');
  });

  testWidgets('doctor profile has its language setting under profile', (
    tester,
  ) async {
    await tester.pumpWidget(_localizedApp(const DoctorPortalPage()));
    await tester.pumpAndSettle();

    expect(find.text('ပင်မစာမျက်နှာ'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('doctor-profile-tab')));
    await tester.pumpAndSettle();
    final languageSetting = find.byKey(
      const ValueKey('doctor-language-setting'),
    );
    await tester.ensureVisible(languageSetting);
    expect(find.text('ဘာသာစကား'), findsOneWidget);
    expect(find.text('မြန်မာ'), findsWidgets);
  });

  testWidgets('admin profile has its language setting under account', (
    tester,
  ) async {
    await tester.pumpWidget(_localizedApp(const SystemAdminDashboardPage()));
    await tester.pumpAndSettle();

    expect(find.text('ပင်မစာမျက်နှာ'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('system-admin-account-tab')));
    await tester.pumpAndSettle();
    final languageSetting = find.byKey(
      const ValueKey('admin-language-setting'),
    );
    await tester.ensureVisible(languageSetting);
    expect(find.text('ဘာသာစကား'), findsOneWidget);
    expect(find.text('မြန်မာ'), findsWidgets);
  });
}
