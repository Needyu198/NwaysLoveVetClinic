import 'data/database_stores.dart';
import 'data/database_status.dart';
import 'data/firebase_service.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'doctor/doctor_portal.dart';
import 'login/doctor_auth_api.dart';
import 'login/login_page.dart';
import 'login/pet_owner_auth_api.dart';
import 'login/system_admin_auth_api.dart';
import 'login/staff_auth_api.dart';
import 'staff/staff_portal.dart';
import 'pet_owner/appointment_booking_page.dart';
import 'pet_owner/contact_clinic_page.dart';
import 'pet_owner/first_aid_information_page.dart';
import 'pet_owner/home_visit_booking_page.dart';
import 'pet_owner/history_page.dart';
import 'pet_owner/medical_services_page.dart';
import 'pet_owner/pet_care_booking_page.dart';
import 'pet_owner/pet_owner_clinic_page.dart';
import 'pet_owner/pet_owner_home_page.dart';
import 'pet_owner/pet_owner_profile_page.dart';
import 'pet_owner/pet_profile_page.dart';
import 'pet_owner/pet_products_page.dart';
import 'pet_owner/pet_add_reminder_page.dart';
import 'pet_owner/pet_reminder_page.dart';
import 'system_admin/system_admin_portal.dart';
import 'l10n/app_localization.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final ValueNotifier<bool> _loginRouteActive = ValueNotifier(true);

class _ChatOverlayRouteObserver extends NavigatorObserver {
  void _updateRoute(Route<dynamic>? route) {
    final routeName = route?.settings.name;
    if (routeName != null) {
      _loginRouteActive.value = routeName == LoginPage.routeName;
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _updateRoute(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _updateRoute(previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _updateRoute(newRoute);
  }
}

final _ChatOverlayRouteObserver _chatOverlayRouteObserver =
    _ChatOverlayRouteObserver();

/// Top-level background handler for FCM messages received while the app is not
/// in the foreground. Must be a top-level function.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // No heavy work here; the OS displays the notification. This handler exists
  // so the plugin can process data messages in the background.
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase before the app starts. This is non-fatal: if Firebase
  // cannot initialize (e.g. missing native config on a platform), the app still
  // runs on the custom backend auth.
  await FirebaseService.instance.ensureInitialized();
  if (FirebaseService.instance.isAvailable) {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }
  await LocaleSettings.instance.load();
  registerDatabaseStores();
  runApp(const NwayLoveVetClinicApp());
}

class NwayLoveVetClinicApp extends StatelessWidget {
  const NwayLoveVetClinicApp({
    this.authApi = const PetOwnerAuthApi(),
    this.doctorAuthApi = const DoctorAuthApi(),
    this.systemAdminAuthApi = const SystemAdminAuthApi(),
    this.staffAuthApi = const StaffAuthApi(),
    super.key,
  });

  final PetOwnerAuthApi authApi;
  final DoctorAuthApi doctorAuthApi;
  final SystemAdminAuthApi systemAdminAuthApi;
  final StaffAuthApi staffAuthApi;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: LocaleSettings.instance,
      builder: (context, _) => MaterialApp(
        builder: (context, child) => DatabaseStatus(
          child: _ClinicChatOverlay(child: child ?? const SizedBox()),
        ),
        navigatorKey: _rootNavigatorKey,
        navigatorObservers: [_chatOverlayRouteObserver],
        title: "Nway's Love Vet Clinic",
        locale: LocaleSettings.instance.locale,
        supportedLocales: AppLocalization.supportedLocales,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFFA1FDD8),
            onPrimary: Color(0xFF000000),
            surface: Color(0xFFF6F8F7),
            onSurface: Color(0xFF000000),
          ),
          // Internal Apple system-family name for SF Pro Rounded.
          fontFamily: '.SF NS Rounded',
          // Calendar/time-picker actions and dialog secondary actions inherit
          // this high-contrast color. This keeps Cancel, OK, Keep, and logout
          // dismissal buttons readable instead of mint-on-white.
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF0B5F45),
              textStyle: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          datePickerTheme: const DatePickerThemeData(
            headerBackgroundColor: Color(0xFFC5F7E3),
            headerForegroundColor: Color(0xFF17211E),
          ),
          timePickerTheme: const TimePickerThemeData(
            backgroundColor: Colors.white,
            dialHandColor: Color(0xFF147D5B),
            hourMinuteTextColor: Color(0xFF17211E),
            dayPeriodTextColor: Color(0xFF17211E),
          ),
          useMaterial3: true,
        ),
        initialRoute: LoginPage.routeName,
        routes: {
          LoginPage.routeName: (context) => LoginPage(
            authApi: authApi,
            doctorAuthApi: doctorAuthApi,
            systemAdminAuthApi: systemAdminAuthApi,
            staffAuthApi: staffAuthApi,
          ),
          DoctorPortalPage.routeName: (context) => const DoctorPortalPage(),
          SystemAdminDashboardPage.routeName: (context) =>
              const SystemAdminDashboardPage(),
          StaffPortalPage.routeName: (context) => const StaffPortalPage(),
          PetOwnerClinicPage.routeName: (context) => const PetOwnerClinicPage(),
          PetOwnerHomePage.routeName: (context) => const PetOwnerHomePage(),
          PetOwnerProfilePage.routeName: (context) =>
              const PetOwnerProfilePage(),
          AppointmentBookingPage.routeName: (context) =>
              const AppointmentBookingPage(),
          ContactClinicPage.routeName: (context) => const ContactClinicPage(),
          MyAppointmentsPage.routeName: (context) => const MyAppointmentsPage(),
          MyQueuePage.routeName: (context) => const MyQueuePage(),
          QueueHistoryPage.routeName: (context) => const QueueHistoryPage(),
          FirstAidInformationPage.routeName: (context) =>
              const FirstAidInformationPage(),
          HistoryPage.routeName: (context) => const HistoryPage(),
          HomeVisitBookingPage.routeName: (context) =>
              const HomeVisitBookingPage(),
          MyHomeVisitsPage.routeName: (context) => const MyHomeVisitsPage(),
          MedicalServicesPage.routeName: (context) =>
              const MedicalServicesPage(),
          PetCareServicesPage.routeName: (context) =>
              const PetCareServicesPage(),
          MyServiceBookingsPage.routeName: (context) =>
              const MyServiceBookingsPage(),
          PetProfilePage.routeName: (context) => const PetProfilePage(),
          PetProductsPage.routeName: (context) => const PetProductsPage(),
          ProductDetailsPage.routeName: (context) => const ProductDetailsPage(),
          PetAddReminderPage.routeName: (context) => const PetAddReminderPage(),
          PetReminderPage.routeName: (context) => const PetReminderPage(),
        },
      ),
    );
  }
}

class _ClinicChatOverlay extends StatefulWidget {
  const _ClinicChatOverlay({required this.child});

  final Widget child;

  @override
  State<_ClinicChatOverlay> createState() => _ClinicChatOverlayState();
}

class _ClinicChatOverlayState extends State<_ClinicChatOverlay> {
  double _right = 18;
  double _bottom = 160;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _loginRouteActive,
      builder: (context, isLoginRoute, _) => LayoutBuilder(
        builder: (context, constraints) => Stack(
          fit: StackFit.expand,
          children: [
            widget.child,
            if (!isLoginRoute)
              Positioned(
                right: _right.clamp(8, constraints.maxWidth - 80),
                bottom: _bottom.clamp(8, constraints.maxHeight - 80),
                child: GestureDetector(
                  key: const ValueKey('movable-clinic-chat-button'),
                  onPanUpdate: (details) {
                    setState(() {
                      _right = (_right - details.delta.dx).clamp(
                        8,
                        constraints.maxWidth - 80,
                      );
                      _bottom = (_bottom + details.delta.dy).clamp(
                        8,
                        constraints.maxHeight - 80,
                      );
                    });
                  },
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(22),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: () => _rootNavigatorKey.currentState?.push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ClinicAiChatPage(),
                        ),
                      ),
                      child: Semantics(
                        key: const ValueKey('clinic-chat-assistant-icon'),
                        label: context.tr('Clinic Assistant'),
                        button: true,
                        child: Image.asset(
                          'assets/photos/icon/clinic_chat_assistant.png',
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
