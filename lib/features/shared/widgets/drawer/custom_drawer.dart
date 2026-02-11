import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pocket_banker/features/profile/pages/profile_page.dart';
import 'package:pocket_banker/features/settings/pages/settings_page.dart';
import 'package:pocket_banker/features/shared/widgets/drawer/drawer_header_widget.dart';
import 'package:pocket_banker/features/shared/widgets/drawer/drawer_menu_items.dart';
import 'package:pocket_banker/features/wallet/pages/wallet_page.dart';
import 'package:pocket_banker/features/authentication/pages/authent_page.dart';
import 'package:pocket_banker/features/authentication/pages/intro_page.dart';
import 'package:pocket_banker/models/profile_model.dart';
import 'package:pocket_banker/services/profile_service.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  final ProfileService _profileService = ProfileService();
  UserProfile? _userProfile;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await _profileService.getUserProfile();
    if (mounted) {
      setState(() {
        _userProfile = profile;
      });
    }
  }

  void _signOut() {
    FirebaseAuth.instance.signOut();
  }

  void _navigateToProfile() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfilePage()),
    );
  }

  void _navigateToWallet() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => WalletPage(showAppBar: true)),
    );
  }

  void _navigateToSettings() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SettingsPage()),
    );
  }

  void _navigateToLogin() {
    Navigator.pop(context);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => AuthentPage()),
      (route) => false,
    );
  }

  void _handleLogout() {
    Navigator.pop(context);
    _signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const IntroPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          final isLoggedIn = snapshot.hasData;
          final user = snapshot.data;

          return Column(
            children: [
              DrawerHeaderWidget(
                isLoggedIn: isLoggedIn,
                user: user,
                userProfile: _userProfile,
                translations: t,
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  transform: Matrix4.translationValues(0, -20, 0),
                  child: Column(
                    children: [
                      SizedBox(height: 15),
                      DrawerMenuItem(
                        icon: Icons.home,
                        title: t.home,
                        onTap: () => Navigator.pop(context),
                      ),
                      Divider(color: Theme.of(context).colorScheme.primary),
                      if (isLoggedIn) ...[
                        DrawerMenuItem(
                          icon: Icons.person,
                          title: t.profile,
                          onTap: _navigateToProfile,
                        ),
                        Divider(color: Theme.of(context).colorScheme.primary),
                        DrawerMenuItem(
                          icon: Icons.wallet,
                          title: t.wallet,
                          onTap: _navigateToWallet,
                        ),
                        Divider(color: Theme.of(context).colorScheme.primary),
                      ],
                      DrawerMenuItem(
                        icon: Icons.settings,
                        title: t.settings,
                        onTap: _navigateToSettings,
                      ),
                      Spacer(),
                      Divider(color: Theme.of(context).colorScheme.primary),
                      if (!isLoggedIn)
                        DrawerMenuItem(
                          icon: Icons.login,
                          title: t.login,
                          onTap: _navigateToLogin,
                          iconColor: Theme.of(
                            context,
                          ).colorScheme.inversePrimary,
                          textColor: Theme.of(
                            context,
                          ).colorScheme.inversePrimary,
                          isBold: true,
                        ),
                      if (isLoggedIn)
                        DrawerMenuItem(
                          icon: Icons.logout,
                          title: t.logout,
                          onTap: _handleLogout,
                          iconColor: Colors.red,
                          textColor: Colors.red,
                          isBold: true,
                        ),

                      SafeArea(top: false, child: SizedBox(height: 20)),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
