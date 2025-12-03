import 'package:flutter/material.dart';


class CProductPriceText extends StatelessWidget {
  const CProductPriceText({super.key, required this.price, this.currencySign = 'FCFA', this.maxLine = 1, this.isLarge = false, this.lineThrough = false});

  final String price, currencySign;
  final int maxLine;
  final bool isLarge;
  final bool lineThrough;

  @override
  Widget build(BuildContext context) {
    return Text(
      price,
      maxLines: maxLine,
      overflow: TextOverflow.ellipsis,
      style: isLarge ? 
             Theme.of(context).textTheme.headlineMedium!.apply(decoration: lineThrough ? TextDecoration.lineThrough : null)
             : Theme.of(context).textTheme.titleMedium!.apply(decoration: lineThrough ? TextDecoration.lineThrough : null)
    );
  }
}