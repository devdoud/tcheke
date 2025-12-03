import 'package:flutter/material.dart';
import 'package:tcheke/utils/constants/colors.dart';
import 'package:tcheke/utils/constants/sizes.dart';
import 'package:tcheke/utils/device/device_utility.dart';
import 'package:tcheke/utils/helpers/helper_functions.dart';

class CSearchContainer extends StatelessWidget {
  const CSearchContainer({
    super.key, required this.text, this.iconstart, this.showBackground = true, this.showBorder = true, this.iconslast, this.onTap
  });

  final String text;
  final IconData? iconstart;
  final IconData? iconslast;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = CHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(CSizes.defaultPadding),
        child: Container(
          width: CDeviceUtils.getScreenWidth(context),
          padding: const EdgeInsets.all(CSizes.sm),
          decoration: BoxDecoration(
            color: showBackground ? dark? CColors.dark : Colors.transparent : Colors.transparent,
            borderRadius: BorderRadius.circular(CSizes.cardRadiusLg),
            border: showBorder ? Border.all(color: CColors.light.withValues(alpha: .5)) : null,
          ),
          child: Row(
            children: [
              Icon(iconstart, color: CColors.light.withValues(alpha: .5), size: CSizes.md,),
              const SizedBox(width: CSizes.sm,),
              Text(text, style: Theme.of(context).textTheme.bodyMedium!.apply(color: CColors.light.withValues(alpha: .5)),),
              Spacer(),
              Icon(iconslast, color: CColors.light.withValues(alpha: .5), size: 12,),
              
            ],
          ),
        ),
      ),
    );
  }
}
