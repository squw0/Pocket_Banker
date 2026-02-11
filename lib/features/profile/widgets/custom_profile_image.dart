import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:pocket_banker/models/profile_model.dart';
import 'package:pocket_banker/core/constants/profile_constants.dart';

class ProfileImageWidget extends StatelessWidget {
  final UserProfile? userProfile;

  const ProfileImageWidget({super.key, required this.userProfile});

  Widget _buildProfileImage() {
    Widget imageWidget;

    if (userProfile?.avatarType == 'photo' &&
        userProfile?.photoUrl != null &&
        userProfile!.photoUrl!.isNotEmpty) {
      imageWidget = CachedNetworkImage(
        imageUrl: userProfile!.photoUrl!,
        imageBuilder: (context, imageProvider) => Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
          ),
        ),
        placeholder: (context, url) =>
            Center(child: CircularProgressIndicator()),
        errorWidget: (context, url, error) => _buildDefaultAvatar(),
      );
    } else if (userProfile?.avatarType != null &&
        userProfile!.avatarType!.startsWith('avatar_')) {
      final index = int.tryParse(userProfile!.avatarType!.split('_')[1]) ?? 0;
      imageWidget = Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.2),
        ),
        child: Center(
          child: Text(
            ProfileConstants.avatars[index % ProfileConstants.avatars.length],
            style: TextStyle(fontSize: ProfileConstants.avatarFontSize),
          ),
        ),
      );
    } else {
      imageWidget = _buildDefaultAvatar();
    }

    return Container(
      width: ProfileConstants.profileImageSize,
      height: ProfileConstants.profileImageSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: ProfileConstants.profileImageBorderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipOval(child: imageWidget),
    );
  }

  Widget _buildDefaultAvatar() {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.2),
      ),
      child: Center(
        child: Text(
          userProfile?.initials ?? '?',
          style: TextStyle(
            fontSize: ProfileConstants.defaultAvatarTextSize,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildProfileImage();
  }
}
