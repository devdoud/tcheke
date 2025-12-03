import 'package:flutter/material.dart';
import 'package:tcheke/utils/constants/colors.dart';
import 'package:tcheke/utils/constants/sizes.dart';

class CVerticalImageText extends StatelessWidget {
  const CVerticalImageText({
    super.key, required this.image, required this.title, this.textColor = CColors.light, this.backgroundColor = CColors.light, this.onTap,
  });

  final String image, title;
  final Color textColor;
  final Color? backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: CSizes.spaceBtwItems),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center ,
        children: [
          Container(
            width: 60,
            height: 60,
            padding: EdgeInsets.all(CSizes.sm),
            decoration: BoxDecoration(
              color: backgroundColor!.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Image(image: AssetImage(image), fit: BoxFit.cover, color: CColors.light,), 
            ),
          ),
          const SizedBox(height: CSizes.spaceBtwItems / 2,),                                    
          SizedBox(
            width: 56,
            child: Text(title, style: Theme.of(context).textTheme.labelMedium!.apply(color: textColor),maxLines: 1, overflow: TextOverflow.ellipsis,),
          )
        ],
      ),
    );
  }
}