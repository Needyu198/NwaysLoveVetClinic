import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:senior_project/doctor/doctor_portal.dart';
import 'package:senior_project/l10n/app_localization.dart';
import 'package:senior_project/staff/staff_portal.dart';
import 'package:senior_project/system_admin/system_admin_portal.dart';

Widget _myanmarApp(Widget home) => MaterialApp(
  locale: const Locale('my'),
  supportedLocales: AppLocalization.supportedLocales,
  localizationsDelegates: const [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: home,
);

void main() {
  testWidgets('staff navigation displays Myanmar labels', (tester) async {
    tester.view.physicalSize = const Size(900, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_myanmarApp(const StaffPortalPage()));
    await tester.pumpAndSettle();

    expect(find.text('ပင်မစာမျက်နှာ'), findsOneWidget);
    await tester.tap(find.text('စီမံခန့်ခွဲမှု'));
    await tester.pumpAndSettle();
    expect(find.text('ချိန်းဆိုမှုများ'), findsWidgets);
    expect(find.text('စာရင်းလက်ကျန်'), findsOneWidget);
  });

  testWidgets('doctor navigation displays Myanmar labels', (tester) async {
    await tester.pumpWidget(
      _myanmarApp(DoctorNavigationBar(selectedIndex: 0, onSelected: (_) {})),
    );

    expect(find.text('ပင်မစာမျက်နှာ'), findsOneWidget);
    expect(find.text('Dashboard'), findsNothing);
  });

  testWidgets('admin navigation displays Myanmar labels', (tester) async {
    await tester.pumpWidget(
      _myanmarApp(
        SystemAdminNavigationBar(selectedIndex: 0, onSelected: (_) {}),
      ),
    );

    expect(find.text('ပင်မစာမျက်နှာ'), findsOneWidget);
    expect(find.text('Dashboard'), findsNothing);
  });
}
