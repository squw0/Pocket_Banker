// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pocket_banker/core/utils/app_localizations.dart';

class EditNameDialog extends StatefulWidget {
  final AppLocalizations translations;
  final String? currentFirstName;
  final String? currentLastName;

  const EditNameDialog({
    super.key,
    required this.translations,
    this.currentFirstName,
    this.currentLastName,
  });

  @override
  State<EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<EditNameDialog> {
  late TextEditingController _firstController;
  late TextEditingController _lastController;

  @override
  void initState() {
    super.initState();
    _firstController = TextEditingController(text: widget.currentFirstName);
    _lastController = TextEditingController(text: widget.currentLastName);
  }

  @override
  void dispose() {
    _firstController.dispose();
    _lastController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: theme.colorScheme.surface,
      title: Text(
        widget.translations.editName,
        style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _firstController,
            inputFormatters: [LengthLimitingTextInputFormatter(30)],
            decoration: InputDecoration(
              labelText: widget.translations.firstName,
              hintText: widget.translations.firstName,
              hintStyle: TextStyle(
                color: theme.colorScheme.onSurface.withOpacity(0.5),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: _lastController,
            inputFormatters: [LengthLimitingTextInputFormatter(30)],
            decoration: InputDecoration(
              labelText: widget.translations.lastName,
              hintText: widget.translations.lastName,
              hintStyle: TextStyle(
                color: theme.colorScheme.onSurface.withOpacity(0.5),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            widget.translations.cancel,
            style: TextStyle(color: Colors.grey),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context, {
              'first': _firstController.text.trim(),
              'last': _lastController.text.trim(),
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF4286f4),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(widget.translations.save),
        ),
      ],
    );
  }
}
