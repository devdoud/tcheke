import 'package:flutter/material.dart';
import 'package:tcheke/utils/constants/colors.dart';

class CShadow {
  static final verticaluctShadow = BoxShadow(
    color: CColors.darkGrey.withValues(alpha: .1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  ); // BoxShadow

  static final horizontalProductShadow = BoxShadow(
    color: CColors.darkGrey.withValues(alpha: .1),
    blurRadius: 30,
    spreadRadius: 5,
    offset: const Offset(2, 0),
  ); // BoxShadow
}