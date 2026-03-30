import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_defaults.dart';
import '../../entrypoint/entrypoint_ui.dart';

class MainFeaturesSection extends StatelessWidget {
  const MainFeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppDefaults.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Features',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkTextPrimary : Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.1,
            children: [
              _buildGlassFeatureCard(
                context,
                icon: Icons.book_outlined,
                title: 'Course Allocation',
                subtitle: 'View & download course allocation',
                color: AppColors.primaryBlue,
                gradientColors: [AppColors.primaryBlue, AppColors.accentCyan],
                onTap: () {
                  // Navigate to Resources page and select Course Allocation tab
                  final entryPointState = entryPointKey.currentState;
                  if (entryPointState != null) {
                    entryPointState.changeTab(1); // Switch to Resources tab (index 1)
                  }
                },
              ),
              _buildGlassFeatureCard(
                context,
                icon: Icons.assignment_outlined,
                title: 'Assignments',
                subtitle: 'Track your tasks',
                color: AppColors.accentPink,
                gradientColors: [AppColors.accentPink, AppColors.primaryPurple],
                onTap: () {
                  // Navigate to Resources page and select Assignments tab
                  final entryPointState = entryPointKey.currentState;
                  if (entryPointState != null) {
                    entryPointState.changeTab(1); // Switch to Resources tab (index 1)
                  }
                },
              ),
              _buildGlassFeatureCard(
                context,
                icon: Icons.calendar_today_outlined,
                title: 'Past Questions',
                subtitle: 'Download Past Questions',
                color: AppColors.accentCyan,
                gradientColors: [AppColors.accentCyan, AppColors.primaryBlue],
                onTap: () {
                  // Navigate to Resources page and select Past Questions tab
                  final entryPointState = entryPointKey.currentState;
                  if (entryPointState != null) {
                    entryPointState.changeTab(1); // Switch to Resources tab (index 1)
                  }
                },
              ),
              _buildGlassFeatureCard(
                context,
                icon: Icons.note_outlined,
                title: 'Notes',
                subtitle: 'Download and Study materials',
                color: AppColors.primaryPurple,
                gradientColors: [AppColors.primaryPurple, AppColors.accentPink],
                onTap: () {
                  // Navigate to Resources page and select Notes tab
                  final entryPointState = entryPointKey.currentState;
                  if (entryPointState != null) {
                    entryPointState.changeTab(1); // Switch to Resources tab (index 1)
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGlassFeatureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: const EdgeInsets.all(16),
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
                        Colors.white.withOpacity(0.7),
                        Colors.white.withOpacity(0.4),
                      ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.15)
                    : Colors.white.withOpacity(0.5),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(isDark ? 0.15 : 0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Gradient Icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: Colors.white, size: 28),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.darkTextPrimary : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
