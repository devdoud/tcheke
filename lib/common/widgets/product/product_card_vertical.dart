import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tcheke/common/icons/c_circular_icon.dart';
import 'package:tcheke/common/styles/shadows.dart';
import 'package:tcheke/common/widgets/custom_shapes/containers/container_rounded.dart';
import 'package:tcheke/common/widgets/images/c_rounded_image.dart';
import 'package:tcheke/common/widgets/texts/product_price_text.dart';
import 'package:tcheke/common/widgets/texts/product_title_text.dart';
import 'package:tcheke/utils/constants/colors.dart';
import 'package:tcheke/utils/constants/image_strings.dart';
import 'package:tcheke/utils/constants/sizes.dart';
import 'package:tcheke/utils/helpers/helper_functions.dart';

class CProductCardVertiical extends StatelessWidget {
  const CProductCardVertiical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = CHelperFunctions.isDarkMode(context);

    return Container(
      width: 180,
      decoration: BoxDecoration(
        boxShadow: [CShadow.verticaluctShadow],
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(CSizes.md),
        color: dark ? CColors.darkGrey : CColors.light,
      ),
      child: Column(
        children: [
          /// Thumbnail, whishlist Button, Discount Tag
          CRoundedContainer(
            height: 180,
            backgroundColor: dark ? CColors.darkGrey : CColors.light,
            padding: EdgeInsets.all(CSizes.sm),
            borderColor: Colors.grey.shade300,
            child: Stack(
              children: [
                CRoundedImage(
                  imageUrl: CImages.product2,
                  fit: BoxFit.contain,
                ),

                Positioned(
                  top: 8,
                  child: CRoundedContainer(
                    radius: CSizes.sm,
                    backgroundColor: CColors.secondary.withValues(alpha: .8),
                    borderColor: Colors.transparent,
                    padding: EdgeInsets.symmetric(horizontal: CSizes.sm, vertical: CSizes.xs),
                    child: Text(
                      '-20%',
                      style: Theme.of(context).textTheme.labelMedium!.apply(
                        color: CColors.dark,
                        fontWeightDelta: 2,
                      ),
                    ),
                  ),
                ),

                /// -- Favorite Icon Button
                CCircularIcon(dark: dark),
              ],
            ),
          ),
          const SizedBox(height: CSizes.spaceBtwItems / 2,),
        
          /// -- Details
                Padding(
                  padding: EdgeInsets.only(left: CSizes.sm),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CProductTitleText(title: 'Mac book Air M1 2020', maxLines: 2, smallSize: true,),
                      const SizedBox(height: CSizes.spaceBtwItems / 2,),
                      Row(
                        children: [
                          Text('Mac', overflow: TextOverflow.ellipsis, maxLines: 1, style: Theme.of(context).textTheme.labelMedium,),
                          SizedBox(width: CSizes.xs,),
                          Icon(Iconsax.verify5, color: CColors.primary, size: CSizes.iconXs)
                        ],
                      ),
                      SizedBox(height: CSizes.spaceBtwItems),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          /// Price
                          CProductPriceText(price: '200000', currencySign: 'FCFA',),

                          Container(
                            decoration: const BoxDecoration(
                              color: CColors.primary,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(CSizes.cardRadiusMd),
                                bottomRight: Radius.circular(CSizes.md)
                              )
                            ),
                            child: SizedBox(
                              width: CSizes.iconLg,
                              height: CSizes.iconLg,
                              child: Center(child: Icon(Iconsax.add, color: CColors.light,))),
                          )
                        ],
                      )
                    ],
                  ),
                )
        ],
      ),
    );
  }
}