import 'data/database_stores.dart';
import 'data/database_status.dart';
import 'data/firebase_service.dart';
import 'data/clinic_api.dart';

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
  double _bottom = 104;

  @override
  Widget build(BuildContext context) {
    final api = ClinicApi.instance;
    final route = Uri.decodeComponent(Uri.base.fragment).toLowerCase();
    final signedInRole =
        api.token != null && (api.role == 'petOwner' || api.role == 'staff');
    // Web deep links can restore an owner/staff page before the in-memory API
    // session has been rehydrated. The assistant currently contains no
    // account-specific data, so allow the shortcut on those app routes too.
    final ownerOrStaffRoute =
        route.startsWith('/pet-owner') || route.startsWith('/staff');
    final showChat = signedInRole || ownerOrStaffRoute;

    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        fit: StackFit.expand,
        children: [
          widget.child,
          const Positioned(
            top: 6,
            right: 10,
            child: SafeArea(child: _LanguageMenu()),
          ),
          if (showChat)
            Positioned(
              right: _right.clamp(8, constraints.maxWidth - 68),
              bottom: _bottom.clamp(8, constraints.maxHeight - 68),
              child: GestureDetector(
                key: const ValueKey('movable-clinic-chat-button'),
                onPanUpdate: (details) {
                  setState(() {
                    _right = (_right - details.delta.dx).clamp(
                      8,
                      constraints.maxWidth - 68,
                    );
                    _bottom = (_bottom + details.delta.dy).clamp(
                      8,
                      constraints.maxHeight - 68,
                    );
                  });
                },
                child: Material(
                  color: const Color(0xFFB8F1DB),
                  elevation: 8,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => _rootNavigatorKey.currentState?.push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ClinicAiChatPage(),
                      ),
                    ),
                    child: SizedBox(
                      width: 60,
                      height: 60,
                      child: Semantics(
                        label: 'Clinic Assistant',
                        button: true,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.pets_rounded,
                              color: Color(0xFF164A39),
                              size: 31,
                            ),
                            Positioned(
                              right: 7,
                              bottom: 7,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Color(0xFFFFFEFB),
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(2),
                                  child: Icon(
                                    Icons.chat_bubble_rounded,
                                    color: Color(0xFF164A39),
                                    size: 12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LanguageMenu extends StatefulWidget {
  const _LanguageMenu();

  @override
  State<_LanguageMenu> createState() => _LanguageMenuState();
}

class _LanguageMenuState extends State<_LanguageMenu> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final languageCode = LocaleSettings.instance.locale.languageCode;
    return Material(
      color: Colors.white.withValues(alpha: 0.96),
      elevation: 3,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.language_rounded, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    languageCode == 'my' ? 'မြန်မာ' : 'EN',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded) ...[
            const Divider(height: 1),
            _languageOption(context, 'en', context.tr('English'), languageCode),
            _languageOption(context, 'my', context.tr('Myanmar'), languageCode),
          ],
        ],
      ),
    );
  }

  Widget _languageOption(
    BuildContext context,
    String code,
    String label,
    String selectedCode,
  ) => InkWell(
    onTap: () {
      setState(() => _expanded = false);
      LocaleSettings.instance.setLanguage(code);
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 18,
            child: code == selectedCode
                ? const Icon(Icons.check_rounded, size: 16)
                : null,
          ),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
    ),
  );
}
