import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_defaults.dart';

class QuickStatsSection extends StatelessWidget {
  const QuickStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Stats',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkTextPrimary : Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildGlassStatCard(
                  context,
                  icon: Icons.school_outlined,
                  label: 'Current CGPA',
                  value: '3.75',
                  color: isDark ? AppColors.darkTextPrimary : Colors.black87,
                  gradientColors: [isDark ? AppColors.darkTextPrimary : Colors.black87, isDark ? AppColors.darkTextPrimary : Colors.black87],
                ),
              ),
              const SizedBox(width: 12),
              // Expanded(
              //   child: _buildGlassStatCard(
              //     context,
              //     icon: Icons.book_outlined,
              //     label: 'Courses',
              //     value: '5',
              //     color: AppColors.accentCyan,
              //     gradientColors: [AppColors.accentCyan, AppColors.primaryBlue],
              //   ),
              // ),
            ],
          ),
          //const SizedBox(height: 12),
          // Row(
          //   children: [
          //     Expanded(
          //       child: _buildGlassStatCard(
          //         context,
          //         icon: Icons.assignment_outlined,
          //         label: 'Pending Tasks',
          //         value: '8',
          //         color: AppColors.accentPink,
          //         gradientColors: [AppColors.accentPink, AppColors.primaryPurple],
          //       ),
          //     ),
          //     const SizedBox(width: 12),
          //     Expanded(
          //       child: _buildGlassStatCard(
          //         context,
          //         icon: Icons.timer_outlined,
          //         label: 'Study Hours',
          //         value: '24h',
          //         color: AppColors.primaryPurple,
          //         gradientColors: [AppColors.primaryPurple, AppColors.accentPink],
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildGlassStatCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required List<Color> gradientColors,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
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
                      Colors.white.withOpacity(0.1),
                      Colors.white.withOpacity(0.1),
                    ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.15)
                  : Colors.white.withOpacity(0.5),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(isDark ? 0.2 : 0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gradient Icon Container
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradientColors.map((c) => c.withOpacity(0.2)).toList(),
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: color.withOpacity(0.3),
                  ),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 16),
              // Value with gradient text
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: gradientColors,
                ).createShader(bounds),
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

