import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tcheke/features/authentification/controllers/onboarding/onboarding_controller.dart';
import 'package:tcheke/utils/constants/colors.dart';
import 'package:tcheke/utils/constants/sizes.dart';
import 'package:tcheke/utils/device/device_utility.dart';
import 'package:tcheke/utils/helpers/helper_functions.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = CHelperFunctions.isDarkMode(context);
    return Positioned(
      right: CSizes.defaultPadding,
      bottom: CDeviceUtils.getBottomNavigationBarHeight(),
      child: ElevatedButton(
        onPressed: () => OnBoardingController.instance.nextPage(), 
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          backgroundColor: dark ? CColors.primary : CColors.dark
          // padding: const EdgeInsets.all(16.0),
        ),
        child: Icon(Iconsax.arrow_right_3)
      ),
    );
  }
}