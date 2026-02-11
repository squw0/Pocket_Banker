// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:pocket_banker/features/shared/widgets/custom_switch.dart';
import 'package:pocket_banker/features/authentication/widgets/custom_login_button.dart';
import 'package:pocket_banker/features/authentication/pages/login_page.dart';
import 'package:pocket_banker/features/authentication/pages/register_page.dart';
import 'package:pocket_banker/features/home/pages/home_page.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final screenHeight = MediaQuery.of(context).size.height;
    final headerHeight = screenHeight * 0.32;

    return Scaffold(
      body: Stack(
        children: [
          // Górny gradient
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              width: double.infinity,
              height: headerHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF373B44), Color(0xFF4286f4)],
                ),
              ),
              child: SafeArea(
                child: Stack(
                  children: [
                    // Przełączniki w rogach
                    Positioned(top: 16, left: 16, child: ThemeSwitch()),
                    Positioned(top: 16, right: 16, child: LanguageSwitch()),
                    Column(
                      children: [
                        SizedBox(height: 70),
                        Expanded(
                          child: Center(
                            child: Text(
                              "Pocket Banker",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 36,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 4),
                                    blurRadius: 10,
                                    color: Colors.black.withOpacity(0.2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Margines dolny aby tekst nie dotykał krawędzi kafelka
                        SizedBox(height: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Dolny kafelek z zawartością
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: screenHeight * 0.73,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Text(
                        t.welcomeToPocketBanker,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12),
                      Text(
                        t.manage,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 40),
                      CustomButton(
                        text: t.signIn,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 16),
                      CustomButton(
                        text: t.signUp,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RegisterPage(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => HomePage()),
                          );
                        },
                        child: Text(
                          t.continueWithoutLogin,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Color(0xFF4286f4),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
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
