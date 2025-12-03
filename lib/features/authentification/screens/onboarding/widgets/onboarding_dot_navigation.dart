import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tcheke/features/authentification/controllers/onboarding/onboarding_controller.dart';
import 'package:tcheke/utils/constants/colors.dart';
import 'package:tcheke/utils/constants/sizes.dart';
import 'package:tcheke/utils/device/device_utility.dart';
import 'package:tcheke/utils/helpers/helper_functions.dart';

class OnBoardingNavigation extends StatelessWidget {
  const OnBoardingNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    final dark = CHelperFunctions.isDarkMode(context);

    return Positioned(
      bottom: CDeviceUtils.getBottomNavigationBarHeight() + 10,
      left: CSizes.defaultPadding,
      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3,
        effect: ExpandingDotsEffect(
          activeDotColor: dark ? CColors.light : CColors.dark, dotHeight: 6,
        ),
      )
      );
  }
}