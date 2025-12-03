import 'package:flutter/material.dart';
import 'package:tcheke/common/widgets/image_text_widgets/vertical_image_text.dart';
import 'package:tcheke/utils/constants/image_strings.dart';

class CHomeCategories extends StatelessWidget {
  const CHomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 6,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return CVerticalImageText(
            image: CImages.imobilierIcon,
            title: 'Imobilier',
            onTap: (){},
          );                           
        },
      ),
    );
  }
}