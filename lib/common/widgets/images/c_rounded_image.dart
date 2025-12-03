import 'package:flutter/material.dart';
import 'package:tcheke/utils/constants/sizes.dart';


class CRoundedImage extends StatelessWidget {
  const CRoundedImage({
    super.key, this.width = double.infinity, this.height = 162, required this.imageUrl, this.onPressed, this.fit, this.padding, this.backgroundColor,
  });

  final double? width, height;
  final String imageUrl;
  // final bool applyImageRadius;
  // final BoxBorder? border;
  final Color? backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  // final bool isNetworkImage;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(CSizes.cardRadiusLg),
          color: backgroundColor,
          image: DecorationImage(
            image: AssetImage(imageUrl),
            fit: fit ?? BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
