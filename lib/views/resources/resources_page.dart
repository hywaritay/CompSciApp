import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_defaults.dart';
import '../../core/routes/app_routes.dart';
import 'components/course_allocation_card.dart';
import 'components/assignments_card.dart';
import 'components/past_questions_card.dart';
import 'components/notes_card.dart';

class ResourcesPage extends StatefulWidget {
  const ResourcesPage({super.key});

  @override
  State<ResourcesPage> createState() => _ResourcesPageState();
}

class _ResourcesPageState extends State<ResourcesPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  String _searchQuery = '';
  int _refreshKey = 0;

  final List<String> _filters = [
    'All',
    'Course Allocation',
    'Assignments',
    'Past Questions',
    'Notes',
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  Future<void> _onRefresh() async {
    setState(() {
      _refreshKey++;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 12),
              Text(
                'Resources refreshed!',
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
                ? [AppColors.darkSurface, AppColors.darkBackground]
                : [Colors.grey.shade50, Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context, isDark),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  color: AppColors.primaryBlue,
                  backgroundColor: isDark ? AppColors.darkCard : Colors.white,
                  strokeWidth: 2.5,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    padding: const EdgeInsets.all(AppDefaults.padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_selectedFilter == 'All' ||
                            _selectedFilter == 'Course Allocation') ...[
                          _buildSectionHeader(
                            context,
                            'Course Allocation',
                            Icons.school_outlined,
                            AppColors.primaryBlue,
                            isDark,
                            () => Navigator.pushNamed(
                              context,
                              AppRoutes.allCourses,
                            ),
                          ),
                          const SizedBox(height: 12),
                          CourseAllocationCard(
                            key: ValueKey('courses_$_refreshKey'),
                            searchQuery: _searchQuery,
                          ),
                          const SizedBox(height: 24),
                        ],
                        if (_selectedFilter == 'All' ||
                            _selectedFilter == 'Assignments') ...[
                          _buildSectionHeader(
                            context,
                            'Assignments',
                            Icons.assignment_outlined,
                            AppColors.accentPink,
                            isDark,
                            () => Navigator.pushNamed(
                              context,
                              AppRoutes.allAssignments,
                            ),
                          ),
                          const SizedBox(height: 12),
                          AssignmentsCard(
                            key: ValueKey('assignments_$_refreshKey'),
                            searchQuery: _searchQuery,
                          ),
                          const SizedBox(height: 24),
                        ],
                        if (_selectedFilter == 'All' ||
                            _selectedFilter == 'Past Questions') ...[
                          _buildSectionHeader(
                            context,
                            'Past Questions & Answers',
                            Icons.quiz_outlined,
                            AppColors.accentCyan,
                            isDark,
                            () => Navigator.pushNamed(
                              context,
                              AppRoutes.allPastQuestions,
                            ),
                          ),
                          const SizedBox(height: 12),
                          PastQuestionsCard(
                            key: ValueKey('pastq_$_refreshKey'),
                            searchQuery: _searchQuery,
                          ),
                          const SizedBox(height: 24),
                        ],
                        if (_selectedFilter == 'All' ||
                            _selectedFilter == 'Notes') ...[
                          _buildSectionHeader(
                            context,
                            'Lecture Notes',
                            Icons.note_outlined,
                            AppColors.primaryPurple,
                            isDark,
                            () => Navigator.pushNamed(
                              context,
                              AppRoutes.allNotes,
                            ),
                          ),
                          const SizedBox(height: 12),
                          NotesCard(
                            key: ValueKey('notes_$_refreshKey'),
                            searchQuery: _searchQuery,
                          ),
                          const SizedBox(height: 24),
                        ],
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildGlassFAB(context),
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
                color: AppColors.primaryBlue.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.primaryBlue,
                            AppColors.primaryPurple,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.folder_special_outlined,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Academic Resources',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withOpacity(0.08)
                            : Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.1)
                              : Colors.grey.withOpacity(0.2),
                        ),
                      ),
                      child: TextField(
                        controller: _searchController,
                        style: TextStyle(
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : Colors.black87,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search resources...',
                          hintStyle: TextStyle(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.placeholder,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.placeholder,
                          ),
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_searchController.text.isNotEmpty)
                                IconButton(
                                  icon: Icon(
                                    Icons.clear,
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.placeholder,
                                  ),
                                  onPressed: () {
                                    _searchController.clear();
                                  },
                                ),
                              IconButton(
                                icon: Icon(
                                  Icons.tune,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.placeholder,
                                ),
                                onPressed: () => _showFilterDialog(context),
                              ),
                            ],
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filters.map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedFilter = filter;
                            });
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  gradient: isSelected
                                      ? const LinearGradient(
                                          colors: [
                                            AppColors.primaryBlue,
                                            AppColors.primaryPurple,
                                          ],
                                        )
                                      : null,
                                  color: isSelected
                                      ? null
                                      : (isDark
                                            ? Colors.white.withOpacity(0.08)
                                            : Colors.grey.withOpacity(0.1)),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.transparent
                                        : (isDark
                                              ? Colors.white.withOpacity(0.1)
                                              : Colors.grey.withOpacity(0.2)),
                                  ),
                                ),
                                child: Text(
                                  filter,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : (isDark
                                              ? AppColors.darkTextPrimary
                                              : Colors.black87),
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    bool isDark,
    VoidCallback onSeeAll,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkTextPrimary : Colors.black87,
            ),
          ),
        ),
        TextButton(
          onPressed: onSeeAll,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'See All',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGlassFAB(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primaryPurple, AppColors.accentPink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryPurple.withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: () {
              _showUploadDialog(context);
            },
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
          ),
        ),
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkSurface.withOpacity(0.95)
                  : Colors.white.withOpacity(0.95),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filter Resources',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : Colors.black87,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.placeholder,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildFilterOption(
                  context,
                  'All Courses',
                  true,
                  AppColors.primaryBlue,
                ),
                _buildFilterOption(
                  context,
                  'Year 1',
                  false,
                  AppColors.accentCyan,
                ),
                _buildFilterOption(
                  context,
                  'Year 2',
                  false,
                  AppColors.primaryPurple,
                ),
                _buildFilterOption(
                  context,
                  'Year 3',
                  false,
                  AppColors.accentPink,
                ),
                _buildFilterOption(
                  context,
                  'Year 4',
                  false,
                  AppColors.primaryBlue,
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterOption(
    BuildContext context,
    String title,
    bool isSelected,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      onTap: () {
        Navigator.pop(context);
      },
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isSelected ? color : color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          isSelected ? Icons.check : Icons.folder_outlined,
          color: isSelected ? Colors.white : color,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          color: isDark ? AppColors.darkTextPrimary : Colors.black87,
        ),
      ),
      trailing: isSelected ? Icon(Icons.check_circle, color: color) : null,
    );
  }

  void _showUploadDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 24,
              bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkSurface.withOpacity(0.95)
                  : Colors.white.withOpacity(0.95),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Upload Resource',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : Colors.black87,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.placeholder,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildUploadOption(
                  context,
                  Icons.assignment_outlined,
                  'Assignment',
                  AppColors.accentPink,
                ),
                _buildUploadOption(
                  context,
                  Icons.quiz_outlined,
                  'Past Question',
                  AppColors.accentCyan,
                ),
                _buildUploadOption(
                  context,
                  Icons.note_outlined,
                  'Lecture Note',
                  AppColors.primaryPurple,
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUploadOption(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    String getFileTypeInfo() {
      switch (title) {
        case 'Assignment':
          return 'PDF, DOCX, or DOC (max 20MB)';
        case 'Lecture Note':
          return 'PDF or DOCX';
        case 'Past Question':
          return 'PDF only';
        default:
          return '';
      }
    }

    return ListTile(
      onTap: () {
        Navigator.pop(context);
        _showUploadForm(context, title, color);
      },
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.darkTextPrimary : Colors.black87,
        ),
      ),
      subtitle: Text(
        getFileTypeInfo().isNotEmpty
            ? getFileTypeInfo()
            : 'Upload a new $title',
        style: TextStyle(
          color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
          fontSize: 12,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: isDark ? AppColors.darkTextSecondary : AppColors.placeholder,
      ),
    );
  }

  void _showUploadForm(BuildContext context, String title, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final courseNameController = TextEditingController();
    final courseCodeController = TextEditingController();
    final assignmentTitleController = TextEditingController();
    int selectedImportance = 1;
    DateTime? selectedDueDate;
    String? selectedFileName;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkSurface.withOpacity(0.95)
                    : Colors.white.withOpacity(0.95),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Upload $title',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? AppColors.darkTextPrimary
                                : Colors.black87,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.close,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.placeholder,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    TextField(
                      controller: courseNameController,
                      style: TextStyle(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : Colors.black87,
                      ),
                      decoration: InputDecoration(
                        labelText: 'Course Name',
                        labelStyle: TextStyle(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.placeholder,
                        ),
                        hintText: 'e.g., Introduction to Programming',
                        hintStyle: TextStyle(
                          color: isDark
                              ? AppColors.darkTextSecondary.withOpacity(0.5)
                              : AppColors.placeholder.withOpacity(0.5),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: isDark
                                ? Colors.white.withOpacity(0.2)
                                : Colors.grey.withOpacity(0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: color),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    TextField(
                      controller: courseCodeController,
                      style: TextStyle(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : Colors.black87,
                      ),
                      decoration: InputDecoration(
                        labelText: 'Course Code',
                        labelStyle: TextStyle(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.placeholder,
                        ),
                        hintText: 'e.g., CS101',
                        hintStyle: TextStyle(
                          color: isDark
                              ? AppColors.darkTextSecondary.withOpacity(0.5)
                              : AppColors.placeholder.withOpacity(0.5),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: isDark
                                ? Colors.white.withOpacity(0.2)
                                : Colors.grey.withOpacity(0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: color),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (title == 'Assignment') ...[
                      TextField(
                        controller: assignmentTitleController,
                        style: TextStyle(
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : Colors.black87,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Assignment Title',
                          labelStyle: TextStyle(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.placeholder,
                          ),
                          hintText: 'e.g., Final Project Submission',
                          hintStyle: TextStyle(
                            color: isDark
                                ? AppColors.darkTextSecondary.withOpacity(0.5)
                                : AppColors.placeholder.withOpacity(0.5),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDark
                                  ? Colors.white.withOpacity(0.2)
                                  : Colors.grey.withOpacity(0.3),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: color),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withOpacity(0.2)
                                : Colors.grey.withOpacity(0.3),
                          ),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<int>(
                            value: selectedImportance,
                            isExpanded: true,
                            dropdownColor: isDark
                                ? AppColors.darkSurface
                                : Colors.white,
                            items: const [
                              DropdownMenuItem(
                                value: 0,
                                child: Text('Low Priority'),
                              ),
                              DropdownMenuItem(
                                value: 1,
                                child: Text('Medium Priority'),
                              ),
                              DropdownMenuItem(
                                value: 2,
                                child: Text('High Priority'),
                              ),
                            ],
                            onChanged: (value) {
                              setModalState(() {
                                selectedImportance = value!;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      InkWell(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now().add(
                              const Duration(days: 7),
                            ),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365),
                            ),
                          );
                          if (date != null) {
                            setModalState(() {
                              selectedDueDate = date;
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white.withOpacity(0.2)
                                  : Colors.grey.withOpacity(0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_today_outlined,
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.placeholder,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                selectedDueDate != null
                                    ? 'Due: ${selectedDueDate!.day}/${selectedDueDate!.month}/${selectedDueDate!.year}'
                                    : 'Select Due Date',
                                style: TextStyle(
                                  color: selectedDueDate != null
                                      ? (isDark
                                            ? AppColors.darkTextPrimary
                                            : Colors.black87)
                                      : (isDark
                                            ? AppColors.darkTextSecondary
                                            : AppColors.placeholder),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    InkWell(
                      onTap: () {
                        setModalState(() {
                          selectedFileName = '${title.toLowerCase()}_file.pdf';
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: color.withOpacity(0.3),
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              selectedFileName != null
                                  ? Icons.check_circle
                                  : Icons.cloud_upload_outlined,
                              color: color,
                              size: 40,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              selectedFileName ?? 'Tap to select file',
                              style: TextStyle(
                                color: color,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (selectedFileName != null)
                              Text(
                                'File selected',
                                style: TextStyle(
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.placeholder,
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('$title uploaded successfully!'),
                              backgroundColor: Colors.green,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Upload $title',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
