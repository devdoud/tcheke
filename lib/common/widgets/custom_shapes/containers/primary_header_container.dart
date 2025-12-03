import 'package:flutter/material.dart';
import 'package:tcheke/common/widgets/custom_shapes/containers/circular_rounded.dart';
import 'package:tcheke/common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import 'package:tcheke/utils/constants/colors.dart';

class CPrimaryHeaderContainer extends StatelessWidget {
  const CPrimaryHeaderContainer({
    super.key, required this.child,
  });

  final Widget child;


  @override
  Widget build(BuildContext context) {
    return CCurvedEdgeWidget(
      child: Container(
            color: CColors.primary,
            padding: const EdgeInsets.all(0),
            child: SizedBox(
              height: 400,
              child: Stack(
    children: [
      Positioned(
        top: -150,
        right: -250, 
        child: CCircularContainer(backgroundColor: CColors.textWhite.withValues(alpha: .1)),
      ),
      Positioned(
        top: 100,
        right: -300, 
        child: CCircularContainer(backgroundColor: CColors.textWhite.withValues(alpha: .1)),
      ),
      child
    ],
              
                ),
            ),
          ),
    );
  }
}