import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pocket_banker/features/prices/pages/price_page.dart';
import 'package:pocket_banker/features/profile/pages/profile_page.dart';
import 'package:pocket_banker/features/settings/pages/settings_page.dart';
import 'package:pocket_banker/features/shared/widgets/custom_bottombar.dart';
import 'package:pocket_banker/features/shared/widgets/drawer/custom_drawer.dart';
import 'package:pocket_banker/features/wallet/pages/wallet_page.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final t = languageProvider.translations;

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final isLoggedIn = snapshot.hasData;

        final pages = isLoggedIn
            ? [
                ProfilePage(showAppBar: false),
                PricePage(),
                WalletPage(showAppBar: false),
              ]
            : [SettingsPage(showAppBar: false), PricePage(), Container()];

        return Scaffold(
          drawer: CustomDrawer(),
          appBar: AppBar(
            title: Text(_getPageTitle(isLoggedIn, t)),
            centerTitle: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
          body: pages[currentIndex],
          bottomNavigationBar: CustomBottomNavigator(
            currentIndex: currentIndex,
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
        );
      },
    );
  }

  String _getPageTitle(bool isLoggedIn, dynamic t) {
    if (isLoggedIn) {
      switch (currentIndex) {
        case 0:
          return t.profile;
        case 1:
          return t.prices;
        case 2:
          return t.wallet;
        default:
          return t.home;
      }
    } else {
      switch (currentIndex) {
        case 0:
          return t.settings;
        case 1:
          return t.prices;
        default:
          return t.home;
      }
    }
  }
}
