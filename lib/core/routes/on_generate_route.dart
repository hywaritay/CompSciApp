import 'package:flutter/cupertino.dart';

import '../../views/dashboard/dashboard_page.dart';
import '../../views/entrypoint/entrypoint_ui.dart';
import '../../views/gpa_calculator/gpa_calculator_page.dart';
import '../../views/login/login_page.dart';
import '../../views/onboarding/onboarding_page.dart';
import '../../views/resources/resources_page.dart';
import '../../views/resources/pages/all_courses_page.dart';
import '../../views/resources/pages/all_assignments_page.dart';
import '../../views/resources/pages/all_past_questions_page.dart';
import '../../views/resources/pages/all_notes_page.dart';
import '../../views/profile/profile_page.dart';
import '../../views/settings/settings_page.dart';
import '../../views/splash/splash_page.dart';
import 'app_routes.dart';
import 'unknown_page.dart';

class RouteGenerator {
  static Route? onGenerate(RouteSettings settings) {
    final route = settings.name;

    switch (route) {
      case AppRoutes.splash:
        return CupertinoPageRoute(builder: (_) => const SplashPage());

      case AppRoutes.onboarding:
        return CupertinoPageRoute(builder: (_) => const OnboardingPage());

      case AppRoutes.entryPoint:
        return CupertinoPageRoute(builder: (_) => const EntryPointUI());

      case AppRoutes.dashboard:
        return CupertinoPageRoute(builder: (_) => const DashboardPage());

      case AppRoutes.gpaCalculator:
        return CupertinoPageRoute(builder: (_) => const GPACalculatorPage());

      case AppRoutes.resources:
        return CupertinoPageRoute(builder: (_) => const ResourcesPage());

      case AppRoutes.allCourses:
        return CupertinoPageRoute(builder: (_) => const AllCoursesPage());

      case AppRoutes.allAssignments:
        return CupertinoPageRoute(builder: (_) => const AllAssignmentsPage());

      case AppRoutes.allPastQuestions:
        return CupertinoPageRoute(builder: (_) => const AllPastQuestionsPage());

      case AppRoutes.allNotes:
        return CupertinoPageRoute(builder: (_) => const AllNotesPage());

      case AppRoutes.profile:
        return CupertinoPageRoute(builder: (_) => const ProfilePage());

      case AppRoutes.settings:
        return CupertinoPageRoute(builder: (_) => const SettingsPage());

      case AppRoutes.login:
        return CupertinoPageRoute(builder: (_) => const LoginPage());

      default:
        return errorRoute();
    }
  }

  static Route? errorRoute() =>
      CupertinoPageRoute(builder: (_) => const UnknownPage());
}
