import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_auth_header.dart';
import 'package:pocket_banker/features/authentication/widgets/register_form_section.dart';
import 'package:pocket_banker/features/shared/widgets/custom_dialog.dart';
import 'package:pocket_banker/features/authentication/pages/intro_page.dart';
import 'package:pocket_banker/services/auth_service.dart';
import 'package:pocket_banker/models/profile_model.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _acceptedTerms = false;

  Future<void> signUp() async {
    if (!mounted) return;
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;

    // Walidacja
    if (!_acceptedTerms) {
      CustomDialog.showError(
        context: context,
        title: t.registerError,
        message: t.pleaseAcceptTerms,
      );
      return;
    }
    if (passwordController.text != confirmPasswordController.text) {
      CustomDialog.showError(
        context: context,
        title: t.registerError,
        message: t.passwordsDontMatch,
      );
      return;
    }
    if (firstNameController.text.trim().isEmpty ||
        lastNameController.text.trim().isEmpty) {
      CustomDialog.showError(
        context: context,
        title: t.registerError,
        message: t.enterName,
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text,
          );

      if (userCredential.user != null) {
        // Natychmiastowe wysłanie e-maila weryfikacyjnego
        await userCredential.user!.sendEmailVerification();

        final profile = UserProfile(
          uid: userCredential.user!.uid,
          email: emailController.text.trim(),
          firstName: firstNameController.text.trim(),
          lastName: lastNameController.text.trim(),
        );

        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set(profile.toJson(), SetOptions(merge: true));

        await FirebaseAuth.instance.signOut();
      }

      if (!mounted) return;

      CustomDialog.showSuccess(
        context: context,
        title: t.registerSuccess,
        message: t.checkEmailForVerification,
        onConfirm: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => IntroPage()),
            (route) => false,
          );
        },
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      _handleAuthError(e.code);
    } catch (e) {
      if (!mounted) return;
      CustomDialog.showError(
        context: context,
        title: t.registerError,
        message: t.unknownErrorMessage,
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> signUpWithGoogle() async {
    if (!mounted) return;
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;

    if (!_acceptedTerms) {
      CustomDialog.showError(
        context: context,
        title: t.registerError,
        message: t.pleaseAcceptTerms,
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final userCredential = await GoogleSignInService.signInWithGoogle();

      if (!mounted) return;

      if (userCredential?.user != null) {
        CustomDialog.showSuccess(
          context: context,
          title: t.loginSuccess,
          message: t.loginSuccessMessage,
          onConfirm: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => IntroPage()),
              (route) => false,
            );
          },
        );
      }
    } catch (e) {
      if (!mounted) return;
      CustomDialog.showError(
        context: context,
        title: t.registerError,
        message: t.unknownErrorMessage,
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _handleAuthError(String code) {
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;
    String title = t.registerError;
    String message = t.unknownErrorMessage;

    switch (code) {
      case 'weak-password':
        title = t.weakPassword;
        message = t.weakPasswordMessage;
        break;
      case 'email-already-in-use':
        title = t.emailAlreadyInUse;
        message = t.emailAlreadyInUseMessage;
        break;
      case 'invalid-email':
        title = t.invalidEmail;
        message = t.invalidEmailMessage;
        break;
      case 'operation-not-allowed':
        title = t.operationNotAllowed;
        message = t.operationNotAllowedMessage;
        break;
      case 'network-request-failed':
        title = t.networkError;
        message = t.networkErrorMessage;
        break;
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
              title: t.createAccount,
              onBackPressed: () => Navigator.pop(context),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: RegisterFormSection(
              firstNameController: firstNameController,
              lastNameController: lastNameController,
              emailController: emailController,
              passwordController: passwordController,
              confirmPasswordController: confirmPasswordController,
              acceptedTerms: _acceptedTerms,
              onTermsChanged: (value) => setState(() => _acceptedTerms = value),
              isLoading: _isLoading,
              onSignUp: signUp,
              onSignUpGoogle: signUpWithGoogle,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
