import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pocket_banker/features/authentication/pages/privacy_policy_page.dart';
import 'package:pocket_banker/features/authentication/pages/terms_of_service_page.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_google_button.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_login_button.dart';
import 'package:pocket_banker/features/authentication/pages/login_page.dart';
import 'package:pocket_banker/features/shared/widgets/custom_textfield.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class RegisterFormSection extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool acceptedTerms;
  final ValueChanged<bool> onTermsChanged;
  final bool isLoading;
  final VoidCallback onSignUp;
  final VoidCallback onSignUpGoogle;

  const RegisterFormSection({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.acceptedTerms,
    required this.onTermsChanged,
    required this.isLoading,
    required this.onSignUp,
    required this.onSignUpGoogle,
  });

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final languageProvider = Provider.of<LanguageProvider>(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.73,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 32, 32, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 25.0, right: 8.0),
                      child: TextField(
                        controller: firstNameController,
                        style: TextStyle(fontFamily: 'Poppins'),
                        inputFormatters: [LengthLimitingTextInputFormatter(30)],
                        decoration: _inputDecoration(context, t.firstName),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 25.0),
                      child: TextField(
                        controller: lastNameController,
                        style: TextStyle(fontFamily: 'Poppins'),
                        inputFormatters: [LengthLimitingTextInputFormatter(30)],
                        decoration: _inputDecoration(context, t.lastName),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              CustomTextfield(
                controller: emailController,
                hintText: t.email,
                obscureText: false,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),
              CustomTextfield(
                controller: passwordController,
                hintText: t.password,
                obscureText: true,
                showPasswordToggle: true,
              ),
              SizedBox(height: 16),
              CustomTextfield(
                controller: confirmPasswordController,
                hintText: t.confirmPassword,
                obscureText: true,
                showPasswordToggle: true,
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: acceptedTerms,
                        onChanged: (value) => onTermsChanged(value ?? false),
                        activeColor: Color(0xFF4286f4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => onTermsChanged(!acceptedTerms),
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.7),
                            ),
                            children: [
                              TextSpan(text: t.iAcceptThe),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          TermsOfServicePage(),
                                    ),
                                  ),
                                  child: Text(
                                    t.termsAndConditions,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13,
                                      color: Color(0xFF4286f4),
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ),
                              TextSpan(
                                text: languageProvider.isPolish
                                    ? ' oraz '
                                    : ' and ',
                              ),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PrivacyPolicyPage(),
                                    ),
                                  ),
                                  child: Text(
                                    t.privacyPolicyInstrumental,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13,
                                      color: Color(0xFF4286f4),
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              CustomButton(text: t.signUp, onTap: isLoading ? null : onSignUp),
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.only(top: 16.0),
                  child: Center(child: CircularProgressIndicator()),
                ),
              SizedBox(height: 24),
              CustomGoogleButton(
                text: t.continueWithGoogle,
                onTap: isLoading ? null : onSignUpGoogle,
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    t.alreadyHaveAccount,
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
                    onTap: isLoading
                        ? null
                        : () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          ),
                    child: Text(
                      t.loginHere,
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
    );
  }

  InputDecoration _inputDecoration(BuildContext context, String hint) {
    return InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.inversePrimary,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Color(0xFF4286f4), width: 2),
      ),
      fillColor: Theme.of(context).colorScheme.surface,
      filled: true,
      hintText: hint,
      hintStyle: TextStyle(
        fontFamily: 'Poppins',
        color: Theme.of(context).colorScheme.primary,
        fontSize: 14,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    );
  }
}
