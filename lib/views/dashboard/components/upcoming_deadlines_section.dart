import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_defaults.dart';
import '../../../core/api/models/assignment_model.dart';
import '../../../core/api/services/assignment_service.dart';

class UpcomingDeadlinesSection extends StatefulWidget {
  const UpcomingDeadlinesSection({super.key});

  @override
  State<UpcomingDeadlinesSection> createState() =>
      _UpcomingDeadlinesSectionState();
}

class _UpcomingDeadlinesSectionState extends State<UpcomingDeadlinesSection> {
  List<AssignmentResponse> _assignments = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadAssignments();
  }

  Future<void> _loadAssignments() async {
    final response = await AssignmentService.getAllAssignments();
    if (mounted) {
      setState(() {
        if (response.success && response.data != null) {
          final now = DateTime.now();
          _assignments =
              response.data!.where((a) => a.dueDate.isAfter(now)).toList()
                ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
          if (_assignments.length > 3) {
            _assignments = _assignments.sublist(0, 3);
          }
        } else {
          _error = response.message;
        }
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppDefaults.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Upcoming Deadlines',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.darkTextPrimary : Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryBlue, AppColors.primaryPurple],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'See All',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (_error != null)
            Center(
              child: Text(
                'Failed to load deadlines',
                style: TextStyle(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.placeholder,
                ),
              ),
            )
          else if (_assignments.isEmpty)
            Center(
              child: Text(
                'No upcoming deadlines',
                style: TextStyle(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.placeholder,
                ),
              ),
            )
          else
            ..._assignments.asMap().entries.map((entry) {
              final assignment = entry.value;
              final dueIn = _formatDueDate(assignment.dueDate);
              final priorityColor = _getPriorityColor(assignment.importance);
              final priorityText = assignment.importanceText;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildGlassDeadlineItem(
                  context,
                  course: '${assignment.courseCode} - ${assignment.courseName}',
                  assignment: assignment.assignmentTitle,
                  dueDate: dueIn,
                  priority: priorityText,
                  color: priorityColor,
                  gradientColors: _getGradientColors(assignment.importance),
                ),
              );
            }),
        ],
      ),
    );
  }

  String _formatDueDate(DateTime dueDate) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
    final difference = due.difference(today).inDays;

    if (difference == 0) return 'Today';
    if (difference == 1) return 'Tomorrow';
    if (difference < 7) return 'In $difference days';
    return '${dueDate.day}/${dueDate.month}/${dueDate.year}';
  }

  Color _getPriorityColor(int importance) {
    switch (importance) {
      case 2:
        return AppColors.accentPink;
      case 1:
        return AppColors.accentCyan;
      default:
        return AppColors.primaryPurple;
    }
  }

  List<Color> _getGradientColors(int importance) {
    switch (importance) {
      case 2:
        return [AppColors.accentPink, AppColors.primaryPurple];
      case 1:
        return [AppColors.accentCyan, AppColors.primaryBlue];
      default:
        return [AppColors.primaryPurple, AppColors.accentPink];
    }
  }

  Widget _buildGlassDeadlineItem(
    BuildContext context, {
    required String course,
    required String assignment,
    required String dueDate,
    required String priority,
    required Color color,
    required List<Color> gradientColors,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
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
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.15)
                  : Colors.white.withOpacity(0.5),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(isDark ? 0.1 : 0.05),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 5,
                height: 55,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: gradientColors,
                  ),
                  borderRadius: BorderRadius.circular(3),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      assignment,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      course,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.placeholder,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: gradientColors
                            .map((c) => c.withOpacity(0.2))
                            .toList(),
                      ),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: color.withOpacity(0.3)),
                    ),
                    child: Text(
                      dueDate,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    priority,
                    style: TextStyle(
                      fontSize: 10,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.placeholder,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
