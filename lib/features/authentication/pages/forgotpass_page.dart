import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_auth_header.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_login_button.dart';
import 'package:pocket_banker/features/shared/widgets/custom_textfield.dart';
import 'package:pocket_banker/features/shared/widgets/custom_dialog.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class ForgotpassPage extends StatefulWidget {
  const ForgotpassPage({super.key});

  @override
  State<ForgotpassPage> createState() => _ForgotpassPageState();
}

class _ForgotpassPageState extends State<ForgotpassPage> {
  final emailController = TextEditingController();
  bool _isLoading = false;

  Future<void> resetPassword() async {
    if (!mounted) return;
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;

    // Sprawdzanie emaila
    if (emailController.text.trim().isEmpty) {
      CustomDialog.showError(
        context: context,
        title: t.error,
        message: t.pleaseEnterEmail,
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );

      if (!mounted) return;

      // Dialog sukcesu
      CustomDialog.showSuccess(
        context: context,
        title: t.passwordResetEmailSent,
        message: t.checkEmailInstructions,
        onConfirm: () {
          Navigator.pop(context); // Powrót do poprzedniej strony
        },
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      final t = Provider.of<LanguageProvider>(
        context,
        listen: false,
      ).translations;

      String title;
      String message;

      switch (e.code) {
        case 'user-not-found':
          title = t.error;
          message = t.noUserFoundWithEmail;
          break;
        case 'invalid-email':
          title = t.invalidEmail;
          message = t.invalidEmailAddress;
          break;
        case 'too-many-requests':
          title = t.tooManyAttempts;
          message = t.tooManyRequests;
          break;
        default:
          title = t.error;
          message = "${t.error}: ${e.code}";
      }

      CustomDialog.showError(context: context, title: title, message: message);
    } catch (e) {
      if (!mounted) return;
      final t = Provider.of<LanguageProvider>(
        context,
        listen: false,
      ).translations;

      CustomDialog.showError(
        context: context,
        title: t.error,
        message: t.errorOccurred,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    return Scaffold(
      body: Stack(
        children: [
          // Nagłówek z gradientem z wycentrowanym tytuł
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AuthHeader(
              title: t.forgotPassword,
              onBackPressed: () => Navigator.pop(context),
            ),
          ),

          // Dolny kafelek z zawartością
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.73,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                child: GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(32, 48, 32, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Pole email
                        CustomTextfield(
                          controller: emailController,
                          hintText: t.email,
                          obscureText: false,
                          keyboardType: TextInputType.emailAddress,
                        ),

                        SizedBox(height: 32),

                        // Przycisk wyślij link
                        CustomButton(
                          text: t.sendResetLink,
                          onTap: _isLoading ? null : resetPassword,
                        ),

                        if (_isLoading)
                          const Padding(
                            padding: EdgeInsets.only(top: 16.0),
                            child: Center(child: CircularProgressIndicator()),
                          ),

                        SizedBox(height: 24),

                        // Link powrotu do logowania
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              t.rememberPassword,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.7),
                              ),
                            ),
                            SizedBox(width: 4),
                            GestureDetector(
                              onTap: _isLoading
                                  ? null
                                  : () {
                                      Navigator.pop(context);
                                    },
                              child: Text(
                                t.backToLogin,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  color: Color(0xFF4286f4),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
