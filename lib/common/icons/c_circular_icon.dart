import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tcheke/utils/constants/colors.dart';

class CCircularIcon extends StatelessWidget {
  const CCircularIcon({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      right: 0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: dark ? CColors.darkGrey.withValues(alpha: .5) : CColors.light.withValues(alpha: .5),
        ),
        child: IconButton(
          onPressed: () {},
          icon: Icon(Iconsax.heart5, color: dark ? CColors.light : Colors.red,),
        ),
      ),
    );
  }
}