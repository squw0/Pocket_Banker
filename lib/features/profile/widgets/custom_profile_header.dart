import 'package:flutter/material.dart';
import 'package:pocket_banker/features/profile/widgets/custom_profile_image.dart';
import 'package:pocket_banker/models/profile_model.dart';
import 'package:pocket_banker/core/utils/app_localizations.dart';

class ProfileHeader extends StatelessWidget {
  final UserProfile? userProfile;
  final AppLocalizations translations;
  final VoidCallback onPhotoTap;

  const ProfileHeader({
    super.key,
    required this.userProfile,
    required this.translations,
    required this.onPhotoTap,
  });

  @override
  Widget build(BuildContext context) {
    // Logika wyboru nazwy do wyświetlenia
    String displayName = translations.user;
    if (userProfile != null) {
      if (userProfile!.firstName != null &&
          userProfile!.firstName!.isNotEmpty &&
          userProfile!.lastName != null &&
          userProfile!.lastName!.isNotEmpty) {
        displayName = '${userProfile!.firstName} ${userProfile!.lastName}';
      } else {
        // Fallback do gettera z modelu (nickname lub część emaila)
        displayName = userProfile!.displayName;
      }
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF373B44), Color(0xFF4286f4)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: onPhotoTap,
                child: Stack(
                  children: [
                    ProfileImageWidget(userProfile: userProfile),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black26, blurRadius: 8),
                          ],
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          color: Color(0xFF4286f4),
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Text(
                displayName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 6),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  userProfile?.email ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
