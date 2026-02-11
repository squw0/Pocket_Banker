import 'package:flutter/material.dart';
import 'package:pocket_banker/core/utils/app_localizations.dart';

class PhotoOptionsSheet extends StatelessWidget {
  final AppLocalizations translations;

  const PhotoOptionsSheet({super.key, required this.translations});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(
              Icons.camera_alt,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: Text(translations.takePhoto),
            onTap: () => Navigator.pop(context, 'camera'),
          ),
          ListTile(
            leading: Icon(
              Icons.photo_library,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: Text(translations.chooseFromGallery),
            onTap: () => Navigator.pop(context, 'gallery'),
          ),
          ListTile(
            leading: Icon(
              Icons.face,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: Text(translations.chooseAvatar),
            onTap: () => Navigator.pop(context, 'avatar'),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
