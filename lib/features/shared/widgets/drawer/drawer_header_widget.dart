import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:pocket_banker/models/profile_model.dart';
import 'package:pocket_banker/core/utils/app_localizations.dart';
import 'package:pocket_banker/core/constants/profile_constants.dart';

class DrawerHeaderWidget extends StatelessWidget {
  final bool isLoggedIn;
  final User? user;
  final UserProfile? userProfile;
  final AppLocalizations translations;

  const DrawerHeaderWidget({
    super.key,
    required this.isLoggedIn,
    required this.user,
    required this.userProfile,
    required this.translations,
  });

  Widget _buildProfileAvatar() {
    if (userProfile?.avatarType == 'photo' &&
        userProfile?.photoUrl != null &&
        userProfile!.photoUrl!.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: userProfile!.photoUrl!,
        imageBuilder: (context, imageProvider) =>
            CircleAvatar(radius: 30, backgroundImage: imageProvider),
        placeholder: (context, url) => CircleAvatar(
          radius: 30,
          backgroundColor: Colors.white.withValues(alpha: 0.2),
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ),
        errorWidget: (context, url, error) => _buildDefaultAvatar(),
      );
    } else if (userProfile?.avatarType != null &&
        userProfile!.avatarType!.startsWith('avatar_')) {
      final index = int.tryParse(userProfile!.avatarType!.split('_')[1]) ?? 0;
      return CircleAvatar(
        radius: 30,
        backgroundColor: Colors.white.withValues(alpha: 0.2),
        child: Text(
          ProfileConstants.avatars[index % ProfileConstants.avatars.length],
          style: TextStyle(fontSize: 32),
        ),
      );
    } else {
      return _buildDefaultAvatar();
    }
  }

  Widget _buildDefaultAvatar() {
    return CircleAvatar(
      radius: 30,
      backgroundColor: Colors.white.withValues(alpha: 0.3),
      child: Text(
        userProfile?.initials ?? '?',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Logika wyboru nazwy do wyświetlenia
    String displayName = translations.user;
    if (userProfile != null) {
      // Sprawdź czy mamy imię i nazwisko
      if (userProfile!.firstName != null &&
          userProfile!.firstName!.isNotEmpty &&
          userProfile!.lastName != null &&
          userProfile!.lastName!.isNotEmpty) {
        displayName = '${userProfile!.firstName} ${userProfile!.lastName}';
      } else if (userProfile!.displayName.isNotEmpty) {
        // Fallback do gettera displayName z modelu (np. nickname)
        displayName = userProfile!.displayName;
      } else {
        // Ostateczny fallback do emaila
        displayName = user?.email?.split('@')[0] ?? translations.user;
      }
    } else {
      displayName = user?.email?.split('@')[0] ?? translations.user;
    }

    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF373B44), Color(0xFF4286f4)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: isLoggedIn && user != null
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _buildProfileAvatar(),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  displayName, // Używamy obliczonej nazwy
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  user?.email ?? '',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 12,
                                    color: Colors.white.withValues(alpha: 0.8),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : Center(
                  child: Text(
                    "Pocket Banker",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
