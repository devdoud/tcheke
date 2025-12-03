import 'package:flutter/material.dart';
import 'package:tcheke/utils/constants/colors.dart';
import 'package:tcheke/utils/constants/sizes.dart';

class CRoundedContainer extends StatelessWidget {
  const CRoundedContainer({super.key, this.width, this.height, this.radius = CSizes.cardRadiusLg, this.child, this.showBorder = false, required this.borderColor, this.backgroundColor = CColors.light, this.margin, this.padding});


  final double? width;
  final double? height;
  final double radius;
  final Widget? child;
  final bool showBorder;
  final Color borderColor;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radius),
        border: showBorder ? Border.all(color: borderColor) : null,
      ),
      child: child,
    );
  }
}