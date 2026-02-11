import 'package:flutter/material.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.isDarkModeOn;

    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Stack(
          children: [
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.light_mode,
                      size: 22,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.3),
                    ),
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.dark_mode,
                      size: 22,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),
            ),

            AnimatedPositioned(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              left: isDarkMode ? 52 : 0,
              top: 0,
              child: GestureDetector(
                onTap: () {
                  themeProvider.switchTheme();
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Icon(
                    isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    size: 22,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ),
            ),

            Positioned.fill(
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (isDarkMode) themeProvider.switchTheme();
                      },
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (!isDarkMode) themeProvider.switchTheme();
                      },
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);

    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Stack(
          children: [
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(
                      child: Opacity(
                        opacity: 0.3,
                        child: Text("🇬🇧", style: TextStyle(fontSize: 22)),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(
                      child: Opacity(
                        opacity: 0.3,
                        child: Text("🇵🇱", style: TextStyle(fontSize: 22)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            AnimatedPositioned(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              left: languageProvider.isPolish ? 52 : 0,
              top: 0,
              child: GestureDetector(
                onTap: () {
                  languageProvider.setLanguage(
                    languageProvider.isPolish ? 'en' : 'pl',
                  );
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      languageProvider.isPolish ? "🇵🇱" : "🇬🇧",
                      style: TextStyle(fontSize: 26),
                    ),
                  ),
                ),
              ),
            ),

            Positioned.fill(
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        await languageProvider.setLanguage('en');
                      },
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        await languageProvider.setLanguage('pl');
                      },
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CurrencySwitch extends StatefulWidget {
  const CurrencySwitch({super.key});

  @override
  State<CurrencySwitch> createState() => _CurrencySwitchState();
}

class _CurrencySwitchState extends State<CurrencySwitch> {
  bool _isPLN = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Stack(
          children: [
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(
                      child: Opacity(
                        opacity: 0.3,
                        child: Text(
                          "\$",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(
                      child: Opacity(
                        opacity: 0.3,
                        child: Text(
                          "zł",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            AnimatedPositioned(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              left: _isPLN ? 52 : 0,
              top: 0,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isPLN = !_isPLN;
                  });
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      _isPLN ? "zł" : "\$",
                      style: TextStyle(
                        fontSize: _isPLN ? 22 : 26,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Positioned.fill(
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (_isPLN) {
                          setState(() {
                            _isPLN = false;
                          });
                        }
                      },
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (!_isPLN) {
                          setState(() {
                            _isPLN = true;
                          });
                        }
                      },
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const NotificationsSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Stack(
          children: [
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.notifications_off,
                      size: 22,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.3),
                    ),
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.notifications_active,
                      size: 22,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),
            ),

            AnimatedPositioned(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              left: value ? 52 : 0,
              top: 0,
              child: GestureDetector(
                onTap: () {
                  onChanged(!value);
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Icon(
                    value
                        ? Icons.notifications_active
                        : Icons.notifications_off,
                    size: 22,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ),
            ),

            Positioned.fill(
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (value) onChanged(false);
                      },
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (!value) onChanged(true);
                      },
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsSwitches extends StatelessWidget {
  final Alignment alignment;
  final double spacing;

  const SettingsSwitches({
    super.key,
    this.alignment = Alignment.topRight,
    this.spacing = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: alignment == Alignment.topRight || alignment == Alignment.topLeft
          ? 16
          : null,
      bottom:
          alignment == Alignment.bottomRight ||
              alignment == Alignment.bottomLeft
          ? 16
          : null,
      right:
          alignment == Alignment.topRight || alignment == Alignment.bottomRight
          ? 16
          : null,
      left: alignment == Alignment.topLeft || alignment == Alignment.bottomLeft
          ? 16
          : null,
      child: Column(
        crossAxisAlignment:
            alignment == Alignment.topLeft || alignment == Alignment.bottomLeft
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        children: [
          ThemeSwitch(),
          SizedBox(height: spacing),
          LanguageSwitch(),
        ],
      ),
    );
  }
}
