import 'package:flutter/material.dart';
import 'package:pocket_banker/features/authentication/pages/forgotpass_page.dart';
import 'package:pocket_banker/features/authentication/pages/register_page.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_google_button.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_login_button.dart';
import 'package:pocket_banker/features/shared/widgets/custom_textfield.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class LoginFormSection extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isLoading;
  final VoidCallback onSignIn;
  final VoidCallback onGoogleSignIn;

  const LoginFormSection({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
    required this.onSignIn,
    required this.onGoogleSignIn,
  });

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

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
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ForgotpassPage()),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 25.0),
                    child: Text(
                      t.forgotPassword,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Color(0xFF4286f4),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              CustomButton(text: t.login, onTap: isLoading ? null : onSignIn),
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.only(top: 16.0),
                  child: Center(child: CircularProgressIndicator()),
                ),
              SizedBox(height: 24),
              CustomGoogleButton(
                text: t.continueWithGoogle,
                onTap: isLoading ? null : onGoogleSignIn,
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    t.notAMember,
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
                        : () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterPage(),
                              ),
                            );
                          },
                    child: Text(
                      t.signUpHere,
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
}
