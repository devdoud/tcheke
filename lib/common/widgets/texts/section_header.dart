import 'package:flutter/material.dart';

class CSectionHeading extends StatelessWidget {
  const CSectionHeading({
    super.key, this.textColor, this.showActionButton = false, required this.title, this.ButtonTitle = 'Voir tout', this.onPressed,
  });

  final Color? textColor;
  final bool showActionButton;
  final String title, ButtonTitle;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
        children: [
          Text('Popular Categories', style: Theme.of(context).textTheme.headlineSmall!.apply(color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis,),
          if(showActionButton) TextButton(onPressed: onPressed, child: Text(ButtonTitle))
        ],
      );
  }
}