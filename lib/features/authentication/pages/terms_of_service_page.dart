// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isPolish = languageProvider.isPolish;
    final t = languageProvider.translations;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text(
          t.termsOfService,
          style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, t.termsOfService),
              SizedBox(height: 8),
              Text(
                isPolish
                    ? 'Data wejścia w życie: 1 Stycznia 2026'
                    : 'Effective Date: January 1, 2026',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              Divider(height: 30),

              _buildSection(
                context,
                '1. ${isPolish ? 'Postanowienia Ogólne' : 'General Provisions'}',
                isPolish
                    ? 'Korzystając z aplikacji Pocket Banker, użytkownik wyraża zgodę na przestrzeganie niniejszego Regulaminu. Aplikacja służy do zarządzania finansami osobistymi i śledzenia aktywów.'
                    : 'By using the Pocket Banker application, you agree to be bound by these Terms. The application is designed for personal finance management and asset tracking.',
              ),

              _buildSection(
                context,
                '2. ${isPolish ? 'Konto Użytkownika' : 'User Account'}',
                isPolish
                    ? '• Rejestracja wymaga podania prawdziwych danych.\n• Użytkownik jest odpowiedzialny za bezpieczeństwo swojego hasła.\n• Zabrania się udostępniania konta osobom trzecim.'
                    : '• Registration requires providing accurate information.\n• You are responsible for the security of your password.\n• Sharing your account with third parties is prohibited.',
              ),

              _buildSection(
                context,
                '3. ${isPolish ? 'Wyłączenie Odpowiedzialności' : 'Disclaimer'}',
                isPolish
                    ? 'Aplikacja Pocket Banker nie świadczy usług doradztwa finansowego. Wszelkie dane prezentowane w aplikacji mają charakter informacyjny. Nie ponosimy odpowiedzialności za decyzje inwestycyjne podjęte na podstawie danych z aplikacji.'
                    : 'Pocket Banker does not provide financial advisory services. All data presented is for informational purposes only. We are not responsible for investment decisions made based on app data.',
              ),
              _buildSection(
                context,
                '4. ${isPolish ? 'Płatności i Subskrypcje' : 'Payments and Subscriptions'}',
                isPolish
                    ? 'Podstawowa wersja aplikacji jest darmowa. Niektóre funkcje mogą wymagać płatnej subskrypcji. Szczegóły dotyczące cen znajdują się w sekcji "Cennik" w aplikacji.'
                    : 'The basic version of the app is free. Some features may require a paid subscription. Pricing details can be found in the "Pricing" section of the app.',
              ),
              _buildSection(
                context,
                '5. ${isPolish ? 'Zmiany w Regulaminie' : 'Changes to Terms'}',
                isPolish
                    ? 'Zastrzegamy sobie prawo do zmiany regulaminu w dowolnym momencie. Dalsze korzystanie z aplikacji oznacza akceptację zmian.'
                    : 'We reserve the right to modify these terms at any time. Continued use of the application constitutes acceptance of the changes.',
              ),

              SizedBox(height: 32),
              Center(
                child: Text(
                  'Pocket Banker Team © 2026',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.inversePrimary,
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              height: 1.5,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
