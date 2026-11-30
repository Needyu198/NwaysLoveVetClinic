import '../data/database_sync.dart';
import '../data/clinic_api.dart';
import 'package:flutter/material.dart';

import '../doctor/doctor_portal.dart';
import '../pet_owner/pet_owner_home_page.dart';
import '../system_admin/system_admin_portal.dart';
import '../staff/staff_portal.dart';
import 'account_auth_api.dart';
import 'forgot_password_page.dart';
import 'doctor_auth_api.dart';
import 'pet_owner_auth_api.dart';
import 'system_admin_auth_api.dart';
import 'staff_auth_api.dart';
import '../l10n/app_localization.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({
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

  static const String routeName = '/login';

  static const Color backgroundColor = Color(0xFFF6F8F7);
  static const Color accentColor = Color(0xFFA1FDD8);
  static const Color textColor = Color(0xFF000000);

  static const String logoAsset =
      "assets/photos/logoandphoto/nways_love_logo.png";
  static const String dogAsset = "assets/photos/logoandphoto/nways_photo.png";
  static const String dogFallbackAsset =
      "assets/photos/logoandphoto/nways_photo.png";
  static const String petsAsset = "assets/photos/logoandphoto/nways_pets.png";

  static const double designWidth = 440;
  static const double designHeight = 956;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final scaleX = constraints.maxWidth / designWidth;
          final scaleY = constraints.maxHeight / designHeight;

          return SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: 48 * scaleX,
                  top: 82 * scaleY,
                  width: 220 * scaleX,
                  height: 220 * scaleX,
                  child: Image.asset(logoAsset, fit: BoxFit.contain),
                ),
                Positioned(
                  left: 34 * scaleX,
                  top: 294 * scaleY,
                  width: 458 * scaleX,
                  height: 898 * scaleY,
                  child: Image.asset(
                    dogAsset,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      dogFallbackAsset,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const SizedBox.shrink(),
                    ),
                  ),
                ),
                Positioned(
                  left: 37 * scaleX,
                  right: 37 * scaleX,
                  bottom: 92 * scaleY,
                  height: 58 * scaleY,
                  child: LoginActionButton(
                    authApi: authApi,
                    doctorAuthApi: doctorAuthApi,
                    systemAdminAuthApi: systemAdminAuthApi,
                    staffAuthApi: staffAuthApi,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class LoginActionButton extends StatelessWidget {
  const LoginActionButton({
    required this.authApi,
    required this.doctorAuthApi,
    required this.systemAdminAuthApi,
    required this.staffAuthApi,
    super.key,
  });

  final PetOwnerAuthApi authApi;
  final DoctorAuthApi doctorAuthApi;
  final SystemAdminAuthApi systemAdminAuthApi;
  final StaffAuthApi staffAuthApi;

  void _showSignInPanel(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.28),
      builder: (context) => SignInPanel(
        authApi: authApi,
        doctorAuthApi: doctorAuthApi,
        systemAdminAuthApi: systemAdminAuthApi,
        staffAuthApi: staffAuthApi,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: LoginPage.accentColor.withValues(alpha: 0.82),
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showSignInPanel(context),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              context.tr('Log in'),
              style: TextStyle(
                color: LoginPage.textColor,
                fontSize: 28,
                fontWeight: FontWeight.w700,
                letterSpacing: 0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SignInPanel extends StatelessWidget {
  const SignInPanel({
    required this.authApi,
    required this.doctorAuthApi,
    required this.systemAdminAuthApi,
    required this.staffAuthApi,
    super.key,
  });

  final PetOwnerAuthApi authApi;
  final DoctorAuthApi doctorAuthApi;
  final SystemAdminAuthApi systemAdminAuthApi;
  final StaffAuthApi staffAuthApi;

  static const Color panelColor = Color(0xB2A1FDD8);
  static const Color buttonColor = Color(0xFF2E2E2E);
  static const Color hintColor = Color(0xFFA7A7A7);

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: FractionallySizedBox(
        heightFactor: 0.54,
        alignment: Alignment.bottomCenter,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final scaleX = constraints.maxWidth / LoginPage.designWidth;
            final scaleY = constraints.maxHeight / 516;

            return ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(54 * scaleX),
              ),
              child: Material(
                color: panelColor,
                child: Stack(
                  children: [
                    Positioned(
                      left: -8 * scaleX,
                      right: -8 * scaleX,
                      bottom: 0,
                      height: 186 * scaleY,
                      child: Image.asset(
                        LoginPage.petsAsset,
                        fit: BoxFit.contain,
                        alignment: Alignment.bottomCenter,
                        errorBuilder: (context, error, stackTrace) =>
                            const SizedBox.shrink(),
                      ),
                    ),
                    SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        79 * scaleX,
                        50 * scaleY,
                        79 * scaleX,
                        158 * scaleY,
                      ),
                      child: SignInForm(
                        authApi: authApi,
                        doctorAuthApi: doctorAuthApi,
                        systemAdminAuthApi: systemAdminAuthApi,
                        staffAuthApi: staffAuthApi,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class SignInForm extends StatefulWidget {
  const SignInForm({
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
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _usePhoneNumber = false;
  bool _isSigningIn = false;
  String? _errorMessage;

  @override
  void dispose() {
    _contactController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final username = _contactController.text.trim();
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = context.tr(
          'Enter your email, username, or phone number and password.',
        );
      });
      return;
    }

    setState(() {
      _isSigningIn = true;
      _errorMessage = null;
    });

    final AccountLoginResult result;
    try {
      result = await AccountAuthApi(
        petOwnerAuthApi: widget.authApi,
        doctorAuthApi: widget.doctorAuthApi,
        systemAdminAuthApi: widget.systemAdminAuthApi,
        staffAuthApi: widget.staffAuthApi,
      ).login(identifier: username, password: password);
    } catch (e, stack) {
      debugPrint('LOGIN/AUTH ERROR: $e');
      debugPrint('$stack');
      if (mounted) {
        setState(() {
          _isSigningIn = false;
          _errorMessage = e.toString();
        });
      }
      return;
    }

    if (!mounted) {
      return;
    }

    if (!result.isSuccess) {
      setState(() {
        _isSigningIn = false;
        _errorMessage = result.message;
      });
      return;
    }

    if (ClinicApi.instance.token != null) {
      try {
        await DatabaseSync.instance.start();
      } catch (e, stack) {
        // Log full details so the exact failing line is visible in the console.
        debugPrint('LOGIN/START ERROR: $e');
        debugPrint('$stack');
        if (mounted) {
          setState(() {
            _isSigningIn = false;
            _errorMessage = e.toString();
          });
        }
        return;
      }
      if (!mounted) return;
    }
    final navigator = Navigator.of(context, rootNavigator: true);
    Navigator.of(context).pop();
    final destination = switch (result.role!) {
      AccountRole.petOwner => PetOwnerHomePage.routeName,
      AccountRole.doctor => DoctorPortalPage.routeName,
      AccountRole.staff => StaffPortalPage.routeName,
      AccountRole.systemAdmin => SystemAdminDashboardPage.routeName,
    };
    navigator.pushReplacementNamed(destination);
  }

  @override
  Widget build(BuildContext context) {
    final contactLabel = context.tr(
      _usePhoneNumber ? 'Phone Number' : 'Email or Username',
    );
    final contactHint = _usePhoneNumber
        ? context.tr('Enter your phone number')
        : context.tr('Enter your Email or Username');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SignInLabel(contactLabel),
        const SizedBox(height: 10),
        SignInTextField(
          key: const ValueKey('contact-field'),
          controller: _contactController,
          hintText: contactHint,
          keyboardType: _usePhoneNumber
              ? TextInputType.phone
              : TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          suffixIcon: _usePhoneNumber
              ? Icons.mail_outline_rounded
              : Icons.phone_iphone_rounded,
          suffixTooltip: context.tr(
            _usePhoneNumber ? 'Use email or username' : 'Use phone number',
          ),
          onSuffixPressed: () {
            setState(() {
              _usePhoneNumber = !_usePhoneNumber;
            });
          },
        ),
        const SizedBox(height: 24),
        SignInLabel(context.tr('Password')),
        const SizedBox(height: 10),
        SignInTextField(
          controller: _passwordController,
          hintText: context.tr('Enter your password'),
          obscureText: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) {
            if (!_isSigningIn) {
              _signIn();
            }
          },
        ),
        if (_errorMessage != null) ...[
          const SizedBox(height: 12),
          Text(
            _errorMessage!,
            style: const TextStyle(
              color: Color(0xFFB3261E),
              fontSize: 13,
              fontWeight: FontWeight.w500,
              letterSpacing: 0,
            ),
          ),
        ],
        const SizedBox(height: 26),
        SizedBox(
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: SignInPanel.buttonColor,
              foregroundColor: Colors.white,
              elevation: 0,
              shadowColor: Colors.transparent,
              shape: const StadiumBorder(),
              padding: EdgeInsets.zero,
            ),
            onPressed: _isSigningIn ? null : _signIn,
            child: _isSigningIn
                ? const SizedBox.square(
                    dimension: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    context.tr('Sign In'),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 24),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            key: const ValueKey('forgot-password'),
            onPressed: () {
              final navigator = Navigator.of(context, rootNavigator: true);
              final identifier = _contactController.text.trim();
              Navigator.of(context).pop();
              navigator.push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      ForgotPasswordPage(initialIdentifier: identifier),
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: LoginPage.textColor,
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              context.tr('Forgot password?'),
              style: TextStyle(
                fontSize: 18,
                decoration: TextDecoration.underline,
                decorationColor: LoginPage.textColor,
                letterSpacing: 0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SignInLabel extends StatelessWidget {
  const SignInLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: LoginPage.textColor,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      ),
    );
  }
}

class SignInTextField extends StatelessWidget {
  const SignInTextField({
    required this.hintText,
    this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.suffixIcon,
    this.suffixTooltip,
    this.onSuffixPressed,
    this.onSubmitted,
    super.key,
  });

  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final IconData? suffixIcon;
  final String? suffixTooltip;
  final VoidCallback? onSuffixPressed;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        onSubmitted: onSubmitted,
        style: const TextStyle(
          color: LoginPage.textColor,
          fontSize: 16,
          letterSpacing: 0,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: SignInPanel.hintColor,
            fontSize: 16,
            letterSpacing: 0,
          ),
          suffixIcon: suffixIcon == null
              ? null
              : IconButton(
                  tooltip: suffixTooltip,
                  onPressed: onSuffixPressed,
                  icon: Icon(suffixIcon, color: LoginPage.textColor, size: 24),
                ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 12,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Color(0xFFD4D4D4), width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: LoginPage.textColor, width: 2),
          ),
        ),
      ),
    );
  }
}
