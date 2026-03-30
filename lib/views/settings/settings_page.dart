import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_defaults.dart';
import '../../main.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _soundEffects = true;
  bool _vibration = true;
  bool _autoSync = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeUpdater = ThemeUpdater.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [
                    AppColors.darkSurface,
                    AppColors.darkBackground,
                  ]
                : [
                    Colors.grey.shade50,
                    Colors.white,
                  ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // Header
                _buildHeader(context, isDark),
                
                const SizedBox(height: 24),
                
                // Appearance Section
                _buildSectionTitle('Appearance', isDark),
                const SizedBox(height: 12),
                _buildAppearanceCard(context, isDark, themeUpdater),
                
                const SizedBox(height: 24),
                
                // Notifications Section
                // _buildSectionTitle('Notifications', isDark),
                // const SizedBox(height: 12),
                // _buildNotificationsCard(context, isDark),
                
                // const SizedBox(height: 24),
                
                // General Section
                // _buildSectionTitle('General', isDark),
                // const SizedBox(height: 12),
                // _buildGeneralCard(context, isDark),
                
                //const SizedBox(height: 24),
                
                // Data & Storage Section
                // _buildSectionTitle('Data & Storage', isDark),
                // const SizedBox(height: 12),
                // _buildDataCard(context, isDark),
                
                // const SizedBox(height: 24),
                
                // About Section
                _buildSectionTitle('About', isDark),
                const SizedBox(height: 12),
                _buildAboutCard(context, isDark),
                
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.topRight,
              colors: isDark
                  ? [
                      AppColors.darkSurface.withOpacity(0.95),
                      AppColors.darkBackground.withOpacity(0.95),
                    ]
                  : [
                      Colors.white.withOpacity(0.95),
                      Colors.white.withOpacity(0.9),
                    ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.accentPink.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.accentPink, AppColors.primaryPurple],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.settings_outlined, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Settings',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.darkTextPrimary : Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.accentPink, AppColors.primaryPurple],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkTextPrimary : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppearanceCard(BuildContext context, bool isDark, ThemeUpdater themeUpdater) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        Colors.white.withOpacity(0.08),
                        Colors.white.withOpacity(0.03),
                      ]
                    : [
                        Colors.white.withOpacity(0.9),
                        Colors.white.withOpacity(0.7),
                      ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.15),
              ),
            ),
            child: _buildSwitchItem(
              context,
              Icons.dark_mode_outlined,
              'Dark Mode',
              'Enable dark theme for better visibility at night',
              AppColors.primaryPurple,
              isDark,
              (value) {
                themeUpdater.toggleTheme();
              },
              isDark,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationsCard(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        Colors.white.withOpacity(0.08),
                        Colors.white.withOpacity(0.03),
                      ]
                    : [
                        Colors.white.withOpacity(0.9),
                        Colors.white.withOpacity(0.7),
                      ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.15),
              ),
            ),
            child: Column(
              children: [
                _buildSwitchItem(
                  context,
                  Icons.notifications_outlined,
                  'Push Notifications',
                  'Receive notifications for assignments and deadlines',
                  AppColors.accentPink,
                  _notifications,
                  (value) {
                    setState(() {
                      _notifications = value;
                    });
                  },
                  isDark,
                ),
                _buildDivider(isDark),
                _buildSwitchItem(
                  context,
                  Icons.music_note_outlined,
                  'Sound Effects',
                  'Play sounds for actions and events',
                  AppColors.primaryBlue,
                  _soundEffects,
                  (value) {
                    setState(() {
                      _soundEffects = value;
                    });
                  },
                  isDark,
                ),
                _buildDivider(isDark),
                _buildSwitchItem(
                  context,
                  Icons.vibration_outlined,
                  'Vibration',
                  'Enable haptic feedback',
                  AppColors.accentCyan,
                  _vibration,
                  (value) {
                    setState(() {
                      _vibration = value;
                    });
                  },
                  isDark,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGeneralCard(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        Colors.white.withOpacity(0.08),
                        Colors.white.withOpacity(0.03),
                      ]
                    : [
                        Colors.white.withOpacity(0.9),
                        Colors.white.withOpacity(0.7),
                      ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.15),
              ),
            ),
            child: Column(
              children: [
                _buildSwitchItem(
                  context,
                  Icons.sync_outlined,
                  'Auto Sync',
                  'Automatically sync data across devices',
                  AppColors.primaryPurple,
                  _autoSync,
                  (value) {
                    setState(() {
                      _autoSync = value;
                    });
                  },
                  isDark,
                ),
                _buildDivider(isDark),
                _buildNavigationItem(
                  context,
                  Icons.language_outlined,
                  'Language',
                  'English',
                  AppColors.accentPink,
                  isDark,
                ),
                _buildDivider(isDark),
                _buildNavigationItem(
                  context,
                  Icons.schedule_outlined,
                  'Schedule',
                  'Default',
                  AppColors.primaryBlue,
                  isDark,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDataCard(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        Colors.white.withOpacity(0.08),
                        Colors.white.withOpacity(0.03),
                      ]
                    : [
                        Colors.white.withOpacity(0.9),
                        Colors.white.withOpacity(0.7),
                      ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.15),
              ),
            ),
            child: Column(
              children: [
                _buildNavigationItem(
                  context,
                  Icons.cloud_outlined,
                  'Cloud Storage',
                  '2.4 GB used',
                  AppColors.accentCyan,
                  isDark,
                ),
                _buildDivider(isDark),
                _buildNavigationItem(
                  context,
                  Icons.cached_outlined,
                  'Clear Cache',
                  '124 MB',
                  AppColors.primaryPurple,
                  isDark,
                ),
                _buildDivider(isDark),
                _buildNavigationItem(
                  context,
                  Icons.download_outlined,
                  'Downloads',
                  '15 files',
                  AppColors.accentPink,
                  isDark,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAboutCard(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        Colors.white.withOpacity(0.08),
                        Colors.white.withOpacity(0.03),
                      ]
                    : [
                        Colors.white.withOpacity(0.9),
                        Colors.white.withOpacity(0.7),
                      ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.15),
              ),
            ),
            child: Column(
              children: [
                _buildNavigationItem(
                  context,
                  Icons.info_outlined,
                  'App Version',
                  '1.0.0',
                  AppColors.primaryBlue,
                  isDark,
                ),
                _buildDivider(isDark),
                _buildNavigationItem(
                  context,
                  Icons.description_outlined,
                  'Terms of Service',
                  '',
                  AppColors.accentCyan,
                  isDark,
                ),
                _buildDivider(isDark),
                _buildNavigationItem(
                  context,
                  Icons.privacy_tip_outlined,
                  'Privacy Policy',
                  '',
                  AppColors.primaryPurple,
                  isDark,
                ),
                _buildDivider(isDark),
                _buildNavigationItem(
                  context,
                  Icons.star_outline,
                  'Rate App',
                  '',
                  AppColors.accentPink,
                  isDark,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Color color,
    bool value,
    ValueChanged<bool> onChanged,
    bool isDark,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.darkTextPrimary : Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: color.withOpacity(0.5),
            inactiveThumbColor: isDark ? Colors.grey.shade400 : Colors.grey.shade300,
            inactiveTrackColor: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItem(
    BuildContext context,
    IconData icon,
    String title,
    String trailing,
    Color color,
    bool isDark,
  ) {
    return ListTile(
      onTap: () {},
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: isDark ? AppColors.darkTextPrimary : Colors.black87,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing.isNotEmpty)
            Text(
              trailing,
              style: TextStyle(
                fontSize: 13,
                color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
              ),
            ),
          const SizedBox(width: 4),
          Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(
      height: 1,
      indent: 70,
      endIndent: 16,
      color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.1),
    );
  }
}
