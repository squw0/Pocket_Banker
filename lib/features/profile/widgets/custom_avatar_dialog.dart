import 'package:flutter/material.dart';
import 'package:pocket_banker/core/utils/app_localizations.dart';
import 'package:pocket_banker/core/constants/profile_constants.dart';

class AvatarPickerDialog extends StatefulWidget {
  final AppLocalizations translations;
  final String? currentAvatarType;

  const AvatarPickerDialog({
    super.key,
    required this.translations,
    this.currentAvatarType,
  });

  @override
  State<AvatarPickerDialog> createState() => _AvatarPickerDialogState();
}

class _AvatarPickerDialogState extends State<AvatarPickerDialog> {
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    if (widget.currentAvatarType != null &&
        widget.currentAvatarType!.startsWith('avatar_')) {
      _selectedIndex =
          int.tryParse(widget.currentAvatarType!.split('_')[1]) ?? 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.translations.chooseAvatar),
      content: SizedBox(
        width: double.maxFinite,
        child: GridView.builder(
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: ProfileConstants.avatars.length,
          itemBuilder: (context, index) {
            final isSelected = _selectedIndex == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.2)
                      : Theme.of(
                          context,
                        ).colorScheme.secondary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Colors.transparent,
                    width: 3,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        ProfileConstants.avatars[index],
                        style: TextStyle(
                          fontSize: ProfileConstants.avatarGridFontSize,
                        ),
                      ),
                    ),
                    if (isSelected)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(widget.translations.cancel),
        ),
        ElevatedButton(
          onPressed: _selectedIndex != null
              ? () => Navigator.of(context).pop(_selectedIndex)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Colors.white,
          ),
          child: Text(widget.translations.save),
        ),
      ],
    );
  }
}
