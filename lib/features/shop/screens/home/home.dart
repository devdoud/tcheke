import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tcheke/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:tcheke/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:tcheke/common/widgets/layouts/grid_layout.dart';
import 'package:tcheke/common/widgets/product/product_card_vertical.dart';
import 'package:tcheke/common/widgets/texts/section_header.dart';
import 'package:tcheke/features/shop/screens/home/widgets/home_app_bar.dart';
import 'package:tcheke/features/shop/screens/home/widgets/home_categorie.dart';
import 'package:tcheke/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:tcheke/utils/constants/image_strings.dart';
import 'package:tcheke/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CPrimaryHeaderContainer(
              child: Column(
                children: [
                  /// -- AppBar
                  CHomeAppBar(),
                  const SizedBox(height: CSizes.spaceBtwSections,),

                  /// -- Search App Bar
                  CSearchContainer(
                    text: 'Recherchez voiture, maison ...',
                    iconstart: Iconsax.search_normal,
                    iconslast: Iconsax.setting_4,
                  ),
                  const SizedBox(height: CSizes.spaceBtwSections,),

                  /// -- categories
                  Padding(
                    padding: const EdgeInsets.only(left: CSizes.defaultPadding),
                    child: Column(
                      children: [
                        /// -- Section Heading
                        CSectionHeading(
                          title: 'Categories',
                          textColor: Colors.white,
                          showActionButton: false,
                        ),
                        const SizedBox(height: CSizes.spaceBtwItems,),

                        /// -- Categories List
                        CHomeCategories()
                      ],
                    ),
                  ),

                ],
              ),
            ),

            /// Body
            Padding(
              padding: const EdgeInsets.all(CSizes.defaultPadding),
              child: Column(
                children: [
                  CPromoSlider(
                    banners: [
                      CImages.banner1,
                      CImages.banner2,
                      CImages.banner3,
                      CImages.banner4,
                      CImages.banner5,
                    ],
                  ),

                  const SizedBox(height: CSizes.spaceBtwItems,),
                  /// -- Popular Products
                  CGridLayout(itemCount: 2, itemBuilder: (_, index) => CProductCardVertiical())
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
