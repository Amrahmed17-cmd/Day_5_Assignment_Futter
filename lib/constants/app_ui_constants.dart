import 'package:classwork_labs/resources/app_images.dart';
import 'package:classwork_labs/ui_model/page_ui_model.dart';

class AppUiConstants {
  AppUiConstants._();

  static final List<PageUiModel> onboardingPages = [
    PageUiModel(
      title: 'Practice Mindfulness',
      description:
      'Get on the right track towards\nmindfulness',
      image: AppImages.onboarding1,
    ),
    PageUiModel(
      title: 'Get started with Yoga',
      description: 'Easily get started with your yoga\njourney',
      image: AppImages.onboarding2,
    ),
    PageUiModel(
      title: 'Unplug your life',
      description: 'Set up different measures to start\nwith your life',
      image: AppImages.onboarding3,
    ),
  ];
}