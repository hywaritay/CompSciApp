import '../../../core/constants/app_images.dart';
import 'onboarding_model.dart';

class OnboardingData {
  static List<OnboardingModel> items = [
    OnboardingModel(
      imageUrl: AppImages.onboarding1,
      headline: 'Add Your Courses',
      description:
          'Easily add all your courses with their respective grades and credit hours.',
    ),
    OnboardingModel(
      imageUrl: AppImages.onboarding2,
      headline: 'Instant GPA Calculation',
      description:
          'Get your Grade Point Average calculated instantly with accurate formulas.',
    ),
    OnboardingModel(
      imageUrl: AppImages.onboarding3,
      headline: 'Track Your Progress',
      description:
          'Monitor your academic performance and plan your path to success.',
    ),
  ];
}
