import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tcheke/utils/constants/colors.dart';


class CCardCounterIcon extends StatelessWidget {
  const CCardCounterIcon({
    super.key, required this.iconColor, required this.onPressed,
  });

  final Color iconColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(onPressed: onPressed, icon: Icon(Iconsax.notification, color: iconColor)),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: CColors.dark.withValues(alpha: .3),
              borderRadius: BorderRadius.circular(9)
            ),
            child: Center(
              child: Text('3', style: Theme.of(context).textTheme.labelSmall!.apply(color: CColors.light, fontWeightDelta: 3, fontSizeFactor: .8),),
            ),
          ),
        )
      ],
    );
  }
}