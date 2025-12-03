import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tcheke/features/authentification/controllers/onboarding/onboarding_controller.dart';
import 'package:tcheke/features/authentification/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:tcheke/features/authentification/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:tcheke/features/authentification/screens/onboarding/widgets/onboarding_pge.dart';
import 'package:tcheke/features/authentification/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:tcheke/utils/constants/image_strings.dart';
import 'package:tcheke/utils/constants/text_strings.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Stack(
        children: [
          /// Horizontal Scrllable Pages
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image: CImages.onBoardingImage1,
                title: CText.onBoardingTitle1,
                subTitle: CText.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: CImages.onBoardingImage2,
                title: CText.onBoardingTitle2,
                subTitle: CText.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: CImages.onBoardingImage3,
                title: CText.onBoardingTitle3,
                subTitle: CText.onBoardingSubTitle3,
              )
            ],
          ),
          /// Skip Button
          OnBoardingSkip(),
          
          /// Dot Navigaton SmoothPageIndicator
          OnBoardingNavigation(),
          
          /// Circular Button
          OnBoardingNextButton()
        ],
      ),
    );
  }
}