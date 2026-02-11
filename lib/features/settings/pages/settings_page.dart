import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/features/settings/widgets/custom_card.dart';
import 'package:pocket_banker/features/shared/widgets/custom_switch.dart';
import 'package:pocket_banker/features/settings/widgets/currency_switch_widget.dart';

import 'package:pocket_banker/features/authentication/pages/privacy_policy_page.dart';
import 'package:pocket_banker/features/authentication/pages/terms_of_service_page.dart';
import 'package:pocket_banker/features/settings/pages/about_page.dart';

class SettingsPage extends StatelessWidget {
  final bool showAppBar;
  const SettingsPage({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    final body = ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CustomCard(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(
                  Icons.palette_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    t.themeMode,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const ThemeSwitch(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        CustomCard(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(
                  Icons.language,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    t.selectLanguage,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const LanguageSwitch(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        CustomCard(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(
                  Icons.attach_money,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    t.currency,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const CurrencySwitchWidget(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Text(
            t.information,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ),

        CustomCard(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PrivacyPolicyPage()),
          ),
          child: _buildTile(
            context,
            t.privacyPolicy,
            Icons.privacy_tip_outlined,
          ),
        ),
        const SizedBox(height: 12),

        CustomCard(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TermsOfServicePage()),
          ),
          child: _buildTile(
            context,
            t.termsOfService,
            Icons.description_outlined,
          ),
        ),
        const SizedBox(height: 12),

        CustomCard(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AboutPage()),
          ),
          child: _buildTile(context, t.about, Icons.info_outline),
        ),
      ],
    );

    return showAppBar
        ? Scaffold(
            backgroundColor: Theme.of(context).colorScheme.surface,
            appBar: AppBar(
              title: Text(t.settings),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: body,
          )
        : body;
  }

  Widget _buildTile(BuildContext context, String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
