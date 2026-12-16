
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';
import '../theme/app_theme_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool isLoading = true;

  static const String _notificationKey = 'notificationsEnabled';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      notifications = prefs.getBool(_notificationKey) ?? true;
      isLoading = false;
    });
  }

  Future<void> _changeNotifications(bool value) async {
    setState(() => notifications = value);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notificationKey, value);
  }

  void _showInfoDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: Text(
            title,
            style: const TextStyle(
              color: AppTheme.brown,
              fontWeight: FontWeight.w900,
            ),
          ),
          content: Text(
            message,
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyLarge?.color,
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'OK',
                style: TextStyle(
                  color: AppTheme.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? AppTheme.brown;

    return Material(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 13,
          ),
          child: Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: AppTheme.brown,
                  size: 24,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: textColor.withValues(alpha: 0.65),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? AppTheme.brown;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: AppTheme.peach,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.settings_rounded,
                      color: AppTheme.brown,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Settings',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // Girl Illustration Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppTheme.peach,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Make it yours!',
                            style: TextStyle(
                              color: AppTheme.brown,
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'Personalize your app experience.',
                            style: TextStyle(
                              color: AppTheme.brown,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 145,
                      height: 165,
                      child: Image.asset(
                        'assets/images/settings_girl.png',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.settings_rounded,
                            size: 75,
                            color: AppTheme.brown,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Profile Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.lime,
                  borderRadius: BorderRadius.circular(23),
                ),
                child: Row(
                  children: [
                    Container(
                      height: 54,
                      width: 54,
                      decoration: BoxDecoration(
                        color: AppTheme.cream,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        color: AppTheme.brown,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 13),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'My Profile',
                            style: TextStyle(
                              color: AppTheme.brown,
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Personalize your account',
                            style: TextStyle(
                              color: AppTheme.brown,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.person_outline_rounded,
                      color: AppTheme.brown,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Text(
                'Preferences',
                style: TextStyle(
                  color: textColor,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 12),

              // Dark Mode
              ValueListenableBuilder<ThemeMode>(
                valueListenable: AppThemeController.themeMode,
                builder: (context, mode, child) {
                  final isDark = mode == ThemeMode.dark;

                  return _buildSettingTile(
                    icon: Icons.dark_mode_rounded,
                    iconColor: const Color(0xFFC9B5F5),
                    title: 'Dark Mode',
                    subtitle: 'Switch between light and dark theme',
                    trailing: Switch.adaptive(
                      value: isDark,
                      activeTrackColor: AppTheme.green,
                      onChanged: (value) {
                        AppThemeController.setDarkMode(value);
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 11),

              // Notifications
              _buildSettingTile(
                icon: Icons.notifications_active_rounded,
                iconColor: AppTheme.yellow,
                title: 'Notifications',
                subtitle: 'Notification preference',
                trailing: isLoading
                    ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : Switch.adaptive(
                  value: notifications,
                  activeTrackColor: AppTheme.green,
                  onChanged: _changeNotifications,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                'General',
                style: TextStyle(
                  color: textColor,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 12),

              _buildSettingTile(
                icon: Icons.info_rounded,
                iconColor: AppTheme.peach,
                title: 'App Information',
                subtitle: 'Version 1.0.0',
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: textColor,
                  size: 28,
                ),
                onTap: () {
                  _showInfoDialog(
                    'App Information',
                    'To-Do List\nVersion 1.0.0\n\nPlan your day and complete your tasks one step at a time.',
                  );
                },
              ),

              const SizedBox(height: 11),

              _buildSettingTile(
                icon: Icons.privacy_tip_rounded,
                iconColor: const Color(0xFFC9B5F5),
                title: 'Privacy Policy',
                subtitle: 'Your data, our priority',
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: textColor,
                  size: 28,
                ),
                onTap: () {
                  _showInfoDialog(
                    'Privacy Policy',
                    'Your tasks and preferences are stored locally on this device. This demo app does not provide an online account or cloud sync.',
                  );
                },
              ),

              const SizedBox(height: 11),

              _buildSettingTile(
                icon: Icons.star_rounded,
                iconColor: AppTheme.lime,
                title: 'About Us',
                subtitle: 'Learn more about this app',
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: textColor,
                  size: 28,
                ),
                onTap: () {
                  _showInfoDialog(
                    'About To-Do List',
                    'A simple and cute task planner designed to help you organize your daily activities.',
                  );
                },
              ),

              const SizedBox(height: 25),

              // App Version
              Center(
                child: Text(
                  'To-Do List • Version 1.0.0',
                  style: TextStyle(
                    color: textColor.withValues(alpha: 0.55),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}