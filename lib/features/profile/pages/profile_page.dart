import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pocket_banker/features/profile/widgets/custom_avatar_dialog.dart';
import 'package:pocket_banker/features/profile/widgets/custom_edit_name_dialog.dart';
import 'package:pocket_banker/features/profile/widgets/custom_photo_options.dart';
import 'package:pocket_banker/features/profile/widgets/custom_profile_header.dart';
import 'package:pocket_banker/models/profile_model.dart';
import 'package:pocket_banker/services/profile_service.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/features/settings/widgets/custom_card.dart';
import 'package:pocket_banker/features/authentication/pages/intro_page.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  final bool showAppBar;
  const ProfilePage({super.key, this.showAppBar = true});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ProfileService _profileService = ProfileService();
  UserProfile? _userProfile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() => _isLoading = true);
    final profile = await _profileService.getUserProfile();
    setState(() {
      _userProfile = profile;
      _isLoading = false;
    });
  }

  Future<void> _handleLogout() async {
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;

    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.logoutTitle),
        content: Text(t.logoutConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(t.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(t.logout),
          ),
        ],
      ),
    );

    if (shouldLogout == true && mounted) {
      await FirebaseAuth.instance.signOut();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const IntroPage()),
          (route) => false,
        );
      }
    }
  }

  Future<void> _showPhotoOptions() async {
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;
    final result = await showModalBottomSheet<String>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => PhotoOptionsSheet(translations: t),
    );

    if (result == null || !mounted) return;

    if (result == 'camera') {
      final image = await _profileService.pickImageFromCamera();
      if (image != null) _uploadPhoto(image);
    } else if (result == 'gallery') {
      final image = await _profileService.pickImageFromGallery();
      if (image != null) _uploadPhoto(image);
    } else if (result == 'avatar') {
      _showAvatarPicker();
    }
  }

  Future<void> _uploadPhoto(File image) async {
    try {
      setState(() => _isLoading = true);
      final photoUrl = await _profileService.uploadProfilePhoto(image);
      final updatedProfile = UserProfile(
        uid: _userProfile!.uid,
        email: _userProfile!.email,
        photoUrl: photoUrl,
        avatarType: 'photo',
        firstName: _userProfile!.firstName,
        lastName: _userProfile!.lastName,
        nickname: _userProfile!.nickname,
        bio: _userProfile?.bio,
        backgroundColor: _userProfile?.backgroundColor,
      );
      await _profileService.updateProfile(updatedProfile);
      await _loadProfile();
      // ignore: empty_catches
    } catch (e) {
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showAvatarPicker() async {
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;
    final selectedIndex = await showDialog<int>(
      context: context,
      builder: (context) => AvatarPickerDialog(
        translations: t,
        currentAvatarType: _userProfile?.avatarType,
      ),
    );

    if (selectedIndex != null && mounted) {
      final updatedProfile = UserProfile(
        uid: _userProfile!.uid,
        email: _userProfile!.email,
        photoUrl: null,
        avatarType: 'avatar_$selectedIndex',
        firstName: _userProfile!.firstName,
        lastName: _userProfile!.lastName,
        nickname: _userProfile!.nickname,
        bio: _userProfile?.bio,
        backgroundColor: _userProfile?.backgroundColor,
      );
      await _profileService.updateProfile(updatedProfile);
      await _loadProfile();
    }
  }

  void _showEditNameDialog() async {
    if (!mounted) return;
    final t = Provider.of<LanguageProvider>(
      context,
      listen: false,
    ).translations;

    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => EditNameDialog(
        translations: t,
        currentFirstName: _userProfile?.firstName,
        currentLastName: _userProfile?.lastName,
      ),
    );

    if (result != null && mounted) {
      final updatedProfile = UserProfile(
        uid: _userProfile!.uid,
        email: _userProfile!.email,
        photoUrl: _userProfile!.photoUrl,
        avatarType: _userProfile!.avatarType,
        firstName: result['first'],
        lastName: result['last'],
        nickname: _userProfile!.nickname,
        bio: _userProfile?.bio,
        backgroundColor: _userProfile?.backgroundColor,
      );
      await _profileService.updateProfile(updatedProfile);
      await _loadProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    if (_isLoading) {
      return widget.showAppBar
          ? Scaffold(
              backgroundColor: Theme.of(context).colorScheme.surface,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                title: Text(t.profile),
                centerTitle: true,
              ),
              body: Center(child: CircularProgressIndicator()),
            )
          : Center(child: CircularProgressIndicator());
    }

    final body = Column(
      children: [
        ProfileHeader(
          userProfile: _userProfile,
          translations: t,
          onPhotoTap: _showPhotoOptions,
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
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  SizedBox(height: 40),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        CustomCard(
                          child: ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            leading: Icon(
                              Icons.photo,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            title: Text(
                              t.changePhoto,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.5),
                            ),
                            onTap: _showPhotoOptions,
                          ),
                        ),
                        SizedBox(height: 12),
                        CustomCard(
                          child: ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            leading: Icon(
                              Icons.person,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            title: Text(
                              t.editName,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.5),
                            ),
                            onTap: _showEditNameDialog,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: ElevatedButton.icon(
                      onPressed: _handleLogout,
                      icon: Icon(Icons.logout),
                      label: Text(t.logout),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ],
    );

    return widget.showAppBar
        ? Scaffold(
            backgroundColor: Theme.of(context).colorScheme.surface,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              title: Text(t.profile),
              centerTitle: true,
            ),
            body: body,
          )
        : body;
  }
}
