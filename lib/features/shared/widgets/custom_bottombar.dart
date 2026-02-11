import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pocket_banker/features/authentication/pages/authent_page.dart';
import 'package:pocket_banker/features/authentication/pages/intro_page.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:provider/provider.dart';

class CustomBottomNavigator extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavigator({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  void signOut(BuildContext context) {
    FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const IntroPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final isLoggedIn = snapshot.hasData;

        final navigationItems = isLoggedIn
            ? [
                {
                  'index': 0,
                  'activeIcon': Icons.person,
                  'inactiveIcon': Icons.person_outlined,
                  'label': t.profile,
                  'action': 'navigate',
                },
                {
                  'index': 1,
                  'activeIcon': Icons.attach_money,
                  'inactiveIcon': Icons.attach_money_outlined,
                  'label': t.prices,
                  'action': 'navigate',
                },
                {
                  'index': 2,
                  'activeIcon': Icons.wallet,
                  'inactiveIcon': Icons.wallet_outlined,
                  'label': t.wallet,
                  'action': 'navigate',
                },
              ]
            : [
                {
                  'index': 0,
                  'activeIcon': Icons.settings,
                  'inactiveIcon': Icons.settings_outlined,
                  'label': t.settings,
                  'action': 'navigate',
                },
                {
                  'index': 1,
                  'activeIcon': Icons.attach_money,
                  'inactiveIcon': Icons.attach_money_outlined,
                  'label': t.prices,
                  'action': 'navigate',
                },
                {
                  'index': 2,
                  'activeIcon': Icons.login,
                  'inactiveIcon': Icons.login_outlined,
                  'label': t.login,
                  'action': 'login',
                },
              ];

        return SafeArea(
          child: Container(
            margin: EdgeInsets.only(top: 10, bottom: 20, left: 20, right: 20),
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(35),
              color: Theme.of(context).colorScheme.secondary,
              boxShadow: [
                BoxShadow(
                  color: Theme.of(
                    context,
                  ).colorScheme.inversePrimary.withValues(alpha: 0.15),
                  blurRadius: 20,
                  spreadRadius: 0,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: navigationItems.map((item) {
                return _buildNavItem(
                  item['index'] as int,
                  item['activeIcon'] as IconData,
                  item['inactiveIcon'] as IconData,
                  item['label'] as String,
                  item['action'] as String,
                  context,
                  isLoggedIn,
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(
    int index,
    IconData activeIcon,
    IconData inactiveIcon,
    String label,
    String action,
    BuildContext context,
    bool isLoggedIn,
  ) {
    final bool isSelected = currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          if (action == 'login') {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => AuthentPage()),
              (route) => false,
            );
          } else if (action == 'navigate') {
            onTap(index);
          }
        },
        borderRadius: BorderRadius.circular(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : inactiveIcon,
              size: isSelected ? 28 : 24,
              color: isSelected
                  ? Theme.of(context).colorScheme.inversePrimary
                  : Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.5),
            ),
            SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected
                    ? Theme.of(context).colorScheme.inversePrimary
                    : Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
