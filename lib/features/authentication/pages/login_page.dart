import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_auth_header.dart';
import 'package:pocket_banker/features/authentication/widgets/login_form_section.dart';
import 'package:pocket_banker/features/shared/widgets/custom_dialog.dart';
import 'package:pocket_banker/features/authentication/pages/authent_page.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/services/auth_service.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> signIn() async {
    // Pobieramy tłumaczenia na początku
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;

    setState(() => _isLoading = true);

    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text,
          );

      if (!mounted) return;

      // Sprawdź czy email został zweryfikowany
      if (userCredential.user != null && !userCredential.user!.emailVerified) {
        final tempEmail = emailController.text.trim();
        final tempPass = passwordController.text;

        await FirebaseAuth.instance.signOut();

        if (!mounted) return;
        setState(() => _isLoading = false);
        _showVerificationDialog(tempEmail, tempPass);
        return;
      }

      if (!mounted) return;

      CustomDialog.showSuccess(
        context: context,
        title: t.loginSuccess,
        message: t.loginSuccessMessage,
        onConfirm: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => AuthentPage()),
            (route) => false,
          );
        },
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      _handleAuthError(e.code);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showVerificationDialog(String email, String password) {
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;

    showDialog(
      context: context, // Używamy kontekstu Ekranu
      barrierDismissible: false,
      // dialogCtx zamiast context aby nie przesłaniać kontekstu Ekranu
      builder: (dialogCtx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFF6B6B), Color(0xFFEE5A6F)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.email_outlined,
                  color: Colors.white,
                  size: 48,
                ),
              ),
              SizedBox(height: 20),
              Text(
                t.emailNotVerified,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              Text(
                t.emailNotVerifiedMessage,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    // Zamknij dialog weryfikacji
                    Navigator.of(context).pop();

                    // Pokaż loader
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (c) =>
                          Center(child: CircularProgressIndicator()),
                    );

                    try {
                      UserCredential cred = await FirebaseAuth.instance
                          .signInWithEmailAndPassword(
                            email: email,
                            password: password,
                          );

                      if (!mounted) return;

                      await cred.user?.sendEmailVerification();
                      await FirebaseAuth.instance.signOut();

                      if (!mounted) return;
                      Navigator.of(context).pop(); // Zamknij loader

                      // Pokaż sukces
                      CustomDialog.showSuccess(
                        context: context,
                        title: t.success,
                        message: t.verificationEmailSent,
                      );
                    } catch (e) {
                      if (!mounted) return;
                      Navigator.of(context).pop(); // Zamknij loader
                      CustomDialog.showError(
                        context: context,
                        title: t.error,
                        message: t.failedToSendEmail,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Color(0xFFFF6B6B),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    t.resendVerificationEmail,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Zamknij dialog
                },
                child: Text(
                  t.close,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> signInWithGoogle() async {
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;
    setState(() => _isLoading = true);

    try {
      await GoogleSignInService.signInWithGoogle();

      if (!mounted) return;

      CustomDialog.showSuccess(
        context: context,
        title: t.loginSuccess,
        message: t.loginSuccessMessage,
        onConfirm: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => AuthentPage()),
            (route) => false,
          );
        },
      );
    } catch (e) {
      if (!mounted) return;
      CustomDialog.showError(
        context: context,
        title: t.loginError,
        message: t.unknownErrorMessage,
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _handleAuthError(String code) {
    if (!mounted) return; // Dodatkowe zabezpieczenie
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;
    String title;
    String message;

    switch (code) {
      case 'user-not-found':
        title = t.userNotFound;
        message = t.userNotFoundMessage;
        break;
      case 'wrong-password':
        title = t.wrongPassword;
        message = t.wrongPasswordMessage;
        break;
      case 'invalid-email':
        title = t.invalidEmail;
        message = t.invalidEmailMessage;
        break;
      case 'user-disabled':
        title = t.accountDisabled;
        message = t.accountDisabledMessage;
        break;
      case 'too-many-requests':
        title = t.tooManyAttempts;
        message = t.tooManyAttemptsMessage;
        break;
      case 'network-request-failed':
        title = t.networkError;
        message = t.networkErrorMessage;
        break;
      case 'operation-not-allowed':
        title = t.operationNotAllowed;
        message = t.operationNotAllowedMessage;
        break;
      default:
        title = t.loginError;
        message = t.unknownErrorMessage;
    }
    CustomDialog.showError(context: context, title: title, message: message);
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AuthHeader(
              title: t.login,
              onBackPressed: () => Navigator.pop(context),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: LoginFormSection(
              emailController: emailController,
              passwordController: passwordController,
              isLoading: _isLoading,
              onSignIn: signIn,
              onGoogleSignIn: signInWithGoogle,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
