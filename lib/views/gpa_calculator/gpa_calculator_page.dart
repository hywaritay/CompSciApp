import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_defaults.dart';

class CourseEntry {
  String grade;
  int creditHours;

  CourseEntry({this.grade = '', this.creditHours = 0});
}

class GPACalculatorPage extends StatefulWidget {
  const GPACalculatorPage({super.key});

  @override
  State<GPACalculatorPage> createState() => _GPACalculatorPageState();
}

class _GPACalculatorPageState extends State<GPACalculatorPage> {
  List<CourseEntry> courses = [CourseEntry()];
  final List<String> grades = ['A', 'B', 'C', 'D', 'E', 'F'];
  final List<int> creditHoursList = [1, 2, 3];

  Map<String, int> gradePoints = {
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        courses = [CourseEntry()];
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.refresh, color: Colors.white),
              const SizedBox(width: 12),
              Text(
                'Calculator reset!',
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.white,
                ),
              ),
            ],
          ),
          backgroundColor: AppColors.primaryBlue,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }
  void addCourse() {
    setState(() {
      courses.add(CourseEntry());
    });
  }
  void removeCourse(int index) {
    if (courses.length > 1) {
      setState(() {
        courses.removeAt(index);
      });
    }
  }
  double get totalWeightedPoints {
    double total = 0;
    for (var course in courses) {
      if (course.grade.isNotEmpty && course.creditHours > 0) {
        total += gradePoints[course.grade]! * course.creditHours;
      }
    }
    return total;
  }
  int get totalCreditHours {
    int total = 0;
    for (var course in courses) {
      if (course.grade.isNotEmpty && course.creditHours > 0) {
        total += course.creditHours;
      }
    }
    return total;
  }
  double get gpa {
    if (totalCreditHours == 0) return 0.0;
    return totalWeightedPoints / totalCreditHours;
  }

  bool get isValid {
    return courses.every((course) =>
        course.grade.isNotEmpty && course.creditHours > 0);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                    AppColors.darkSurface,
                  ]
                : [
                    AppColors.primaryBlue.withOpacity(0.1),
                    Colors.white,
                    AppColors.primaryPurple.withOpacity(0.05),
                  ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Glass App Bar
              _buildGlassAppBar(context, isDark),            
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  color: AppColors.primaryBlue,
                  backgroundColor: isDark ? AppColors.darkCard : Colors.white,
                  strokeWidth: 2.5,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    padding: const EdgeInsets.all(AppDefaults.padding),
                    itemCount: courses.length,
                    itemBuilder: (context, index) {
                      return _buildGlassCourseCard(context, index, isDark);
                    },
                  ),
                ),
              ),
              _buildGlassResultsCard(context, isDark),
              
              _buildActionButtons(context, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassAppBar(BuildContext context, bool isDark) {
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
                      AppColors.darkSurface.withOpacity(0.9),
                      AppColors.darkBackground.withOpacity(0.9),
                    ]
                  : [
                      AppColors.primaryBlue.withOpacity(0.9),
                      AppColors.primaryPurple.withOpacity(0.8),
                    ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryBlue.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.arrow_back_ios_new, size: 18),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Colors.white, Colors.white],
              ).createShader(bounds),
              child: const Text(
                'GPA Calculator',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.refresh, size: 18),
                ),
                onPressed: () {
                  setState(() {
                    courses = [CourseEntry()];
                  });
                },
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassCourseCard(BuildContext context, int index, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10), // Reduced bottom padding
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14), // Smaller corner radius
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6), // Lower blur
          child: Container(
            padding: const EdgeInsets.all(10), // Reduced card padding
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        Colors.white.withOpacity(0.06),
                        Colors.white.withOpacity(0.02),
                      ]
                    : [
                        Colors.white.withOpacity(0.85),
                        Colors.white.withOpacity(0.55),
                      ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.12)
                    : Colors.white.withOpacity(0.35),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlue.withOpacity(isDark ? 0.07 : 0.08),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), // Reduced title padding
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primaryBlue, AppColors.primaryPurple],
                        ),
                        borderRadius: BorderRadius.circular(8), // Smaller badge
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryBlue.withOpacity(0.18),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        'Course ${index + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontSize: 12, // Slightly smaller font
                        ),
                      ),
                    ),
                    if (courses.length > 1)
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.07),
                          borderRadius: BorderRadius.circular(8), // Reduced radius
                          border: Border.all(color: Colors.red.withOpacity(0.25)),
                        ),
                        child: IconButton(
                          onPressed: () => removeCourse(index),
                          icon: const Icon(Icons.delete_outline, color: Colors.red, size: 18), // Reduced icon size
                          tooltip: 'Remove Course',
                          padding: const EdgeInsets.all(0), // Remove inside padding
                          constraints: const BoxConstraints(), // Remove constraints for smaller icon
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10), // Reduce space after title row
                Row(
                  children: [
                    Expanded(
                      child: _buildGlassDropdown(
                        context,
                        label: 'Grade',
                        hint: 'Select',
                        value: courses[index].grade.isEmpty
                            ? null
                            : courses[index].grade,
                        items: grades.map((grade) {
                          return DropdownMenuItem(
                            value: grade,
                            child: Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: _getGradeColor(grade),
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      grade,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 7),
                                Text(
                                  '${gradePoints[grade]} pts',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            courses[index].grade = value ?? '';
                          });
                        },
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 8), // Less space between dropdowns
                    Expanded(
                      child: _buildGlassDropdown(
                        context,
                        label: 'Credits',
                        hint: 'Select',
                        value: courses[index].creditHours == 0
                            ? null
                            : courses[index].creditHours,
                        items: creditHoursList.map((credits) {
                          return DropdownMenuItem(
                            value: credits,
                            child: Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [AppColors.accentCyan, AppColors.primaryBlue],
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$credits',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 7),
                                Text(
                                  'Credits',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            courses[index].creditHours = value ?? 0;
                          });
                        },
                        isDark: isDark,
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

  List<Color> _getGradeColor(String grade) {
    switch (grade) {
      case 'A':
        return [Colors.green.shade400, Colors.green.shade600];
      case 'B':
        return [Colors.blue.shade400, Colors.blue.shade600];
      case 'C':
        return [Colors.orange.shade400, Colors.orange.shade600];
      case 'D':
        return [Colors.amber.shade400, Colors.amber.shade600];
      case 'E':
        return [Colors.red.shade300, Colors.red.shade400];
      case 'F':
        return [Colors.red.shade600, Colors.red.shade800];
      default:
        return [AppColors.primaryBlue, AppColors.primaryPurple];
    }
  }

  Widget _buildGlassDropdown<T>(
    BuildContext context, {
    required String label,
    required String hint,
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.08)
                    : Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.15)
                      : Colors.grey.withOpacity(0.2),
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<T>(
                  value: value,
                  hint: Text(
                    hint,
                    style: TextStyle(
                      fontSize: 14,
                      color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
                    ),
                  ),
                  isExpanded: true,
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
                  ),
                  dropdownColor: isDark ? AppColors.darkCard : Colors.white,
                  items: items,
                  onChanged: onChanged,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGlassResultsCard(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), // Reduced padding
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14), // Smaller border radius
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7), // Lower blur for a subtler effect
          child: Container(
            padding: const EdgeInsets.all(12), // Reduced inner padding
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primaryBlue.withOpacity(isDark ? 0.28 : 0.77),
                  AppColors.primaryPurple.withOpacity(isDark ? 0.28 : 0.77),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withOpacity(0.23),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlue.withOpacity(0.23),
                  blurRadius: 11,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildResultItem(
                      'Total Credits',
                      '$totalCreditHours',
                      Icons.school_outlined,
                      isDark,
                    ),
                    Container(
                      width: 1,
                      height: 28, // Reduced divider height
                      color: Colors.white.withOpacity(0.23),
                    ),
                    _buildResultItem(
                      'Total Points',
                      totalWeightedPoints.toStringAsFixed(1),
                      Icons.analytics_outlined,
                      isDark,
                    ),
                  ],
                ),
                const SizedBox(height: 8), // Reduced vertical spacing
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(9), // Reduced padding
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.16),
                    borderRadius: BorderRadius.circular(7), // Smaller radius
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.emoji_events_outlined,
                        color: Colors.amber,
                        size: 20, // Reduced icon size
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your GPA',
                            style: TextStyle(
                              fontSize: 10, // Smaller font
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [Colors.white, Colors.amber],
                            ).createShader(bounds),
                            child: Text(
                              gpa.toStringAsFixed(2),
                              style: const TextStyle(
                                fontSize: 22, // Smaller GPA number
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultItem(String label, String value, IconData icon, bool isDark) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.white.withOpacity(0.8), size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(10), // less padding
      child: Row(
        children: [
          Expanded(
            child: _buildGlassButton(
              context,
              onTap: addCourse,
              icon: Icons.add,
              label: 'Add Course',
              gradientColors: [
                Colors.white.withOpacity(isDark ? 0.15 : 0.3),
                Colors.white.withOpacity(isDark ? 0.1 : 0.2),
              ],
              textColor: isDark ? Colors.white : AppColors.primaryBlue,
              borderColor: isDark ? Colors.white.withOpacity(0.3) : AppColors.primaryBlue,
              height: 36, // pass height param
              iconSize: 18,
              fontSize: 13,
              verticalPadding: 8,
            ),
          ),
          const SizedBox(width: 10), // less spacing between buttons
          Expanded(
            child: _buildGlassButton(
              context,
              onTap: isValid
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const Icon(Icons.emoji_events, color: Colors.amber),
                              const SizedBox(width: 12),
                              Text(
                                'Your GPA is ${gpa.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          backgroundColor: AppColors.primaryBlue,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    }
                  : null,
              icon: Icons.calculate,
              label: 'Calculate',
              gradientColors: [AppColors.primaryBlue, AppColors.primaryPurple],
              textColor: Colors.white,
              borderColor: Colors.transparent,
              height: 36,
              iconSize: 18,
              fontSize: 13,
              verticalPadding: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassButton(
    BuildContext context, {
    required VoidCallback? onTap,
    required IconData icon,
    required String label,
    required List<Color> gradientColors,
    required Color textColor,
    required Color borderColor,
    double height = 40, // default value for backwards compatibility
    double iconSize = 22,
    double fontSize = 15,
    double verticalPadding = 16,
  }) {
    return SizedBox(
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: verticalPadding),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor, width: 1.5),
                boxShadow: onTap != null
                    ? [
                        BoxShadow(
                          color: AppColors.primaryBlue.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: textColor, size: iconSize),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      fontSize: fontSize,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
