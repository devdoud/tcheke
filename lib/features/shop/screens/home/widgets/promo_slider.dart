import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tcheke/common/widgets/custom_shapes/containers/circular_rounded.dart';
import 'package:tcheke/common/widgets/images/c_rounded_image.dart';
import 'package:tcheke/features/shop/controllers/home_controller.dart';
import 'package:tcheke/utils/constants/colors.dart';
import 'package:tcheke/utils/constants/sizes.dart';

class CPromoSlider extends StatelessWidget {
  const CPromoSlider({
    super.key, required this.banners,
  });


  final List<String> banners;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      children: [
        CarouselSlider(
          items: banners.map((url) => CRoundedImage(imageUrl: url)).toList(),
          options: CarouselOptions(
            viewportFraction: 1,
            onPageChanged: (index, _) => controller.updatePageIndicator(index),
          )
        ),
        SizedBox(height: CSizes.spaceBtwItems,),
        Obx(
          ()=>Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 0; i < banners.length; i++)
              CCircularContainer(
                height: 4,
                width: 10,
                margin: EdgeInsets.only(right: 10),
                radius: 10,
                backgroundColor: controller.carousalCurrentIndex.value == i ? CColors.primary : CColors.grey.withValues(alpha: .5),
              ),
            ],
          ),
        ),               
      ],
    );
  }
}
