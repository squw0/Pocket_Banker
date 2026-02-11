import 'package:flutter/material.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isPolish = languageProvider.isPolish;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text(
          isPolish ? 'Polityka Prywatności' : 'Privacy Policy',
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
              Text(
                isPolish ? 'Ochrona Twoich Danych' : 'Protecting Your Data',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
              ),
              SizedBox(height: 8),
              Text(
                isPolish
                    ? 'Data aktualizacji: Styczeń 2026'
                    : 'Last Updated: January 2026',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              Divider(height: 30),

              _buildSection(
                context,
                '1. ${isPolish ? 'Gromadzone Dane' : 'Data Collection'}',
                isPolish
                    ? 'Gromadzimy dane niezbędne do funkcjonowania aplikacji, takie jak: adres email, nazwa użytkownika, dane transakcji finansowych wprowadzane ręcznie oraz preferencje aplikacji.'
                    : 'We collect data necessary for the app functionality, such as: email address, username, manually entered transaction data, and app preferences.',
              ),

              _buildSection(
                context,
                '2. ${isPolish ? 'Wykorzystanie Danych' : 'Data Usage'}',
                isPolish
                    ? 'Dane wykorzystywane są wyłącznie w celu:\n• Uwierzytelniania użytkownika (Firebase Auth)\n• Synchronizacji portfela (Firestore)\n• Personalizacji ustawień\n• Analizy błędów aplikacji'
                    : 'Data is used solely for:\n• User authentication (Firebase Auth)\n• Portfolio synchronization (Firestore)\n• Settings personalization\n• App error analysis',
              ),

              _buildSection(
                context,
                '3. ${isPolish ? 'Bezpieczeństwo' : 'Security'}',
                isPolish
                    ? 'Stosujemy standardowe w branży szyfrowanie transmisji danych (SSL/TLS). Baza danych jest zabezpieczona regułami bezpieczeństwa Firebase, zapewniającymi dostęp tylko dla właściciela konta.'
                    : 'We use industry-standard encryption for data transmission (SSL/TLS). The database is secured with Firebase security rules, ensuring access only for the account owner.',
              ),

              _buildSection(
                context,
                '4. ${isPolish ? 'Usuwanie Konta' : 'Account Deletion'}',
                isPolish
                    ? 'Masz prawo zażądać całkowitego usunięcia swoich danych. Opcja usunięcia konta dostępna jest poprzez kontakt z nami.'
                    : 'You have the right to request full deletion of your data. The account deletion option is available by contacting us.',
              ),

              _buildSection(
                context,
                '5. ${isPolish ? 'Kontakt' : 'Contact'}',
                isPolish
                    ? 'W razie pytań dotyczących prywatności prosimy o kontakt pod adresem: privacy@pocketbanker.com'
                    : 'If you have any privacy-related questions, please contact us at: privacy@pocketbanker.com',
              ),
              SizedBox(height: 32),
            ],
          ),
        ),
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
              height: 1.6,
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
