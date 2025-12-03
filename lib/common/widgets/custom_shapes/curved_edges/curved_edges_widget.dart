import 'package:flutter/material.dart';
import 'package:tcheke/common/widgets/custom_shapes/curved_edges/curved_edge.dart';

class CCurvedEdgeWidget extends StatelessWidget {
  const CCurvedEdgeWidget({
    super.key,
    this.child
  });

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CCustomCurvedEdges(),
      child: child
    );
  }
}