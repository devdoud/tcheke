import 'package:flutter/material.dart';
import 'package:tcheke/common/products/cart/cart_menu_icon.dart';
import 'package:tcheke/common/widgets/appbar/appbar.dart';
import 'package:tcheke/utils/constants/colors.dart';
import 'package:tcheke/utils/constants/text_strings.dart';

class CHomeAppBar extends StatelessWidget {
  const CHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return CAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(CText.homeAppbarTitle, style: Theme.of(context).textTheme.bodyMedium!.apply(color: Colors.white),),
          Text(CText.homeAppbarSubTitle, style: Theme.of(context).textTheme.headlineSmall!.apply(color: Colors.white, fontWeightDelta: 2),),
        ],
        ),
      actions: [
        CCardCounterIcon(iconColor: CColors.light, onPressed: (){})
      ],
    );
  }
}