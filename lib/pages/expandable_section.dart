// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

/// The shared ease-in curve for expandable sections.
final Animatable<double> easeInTween = CurveTween(curve: Curves.easeIn);

/// Displays a header and its expanding or collapsing child.
class ExpandableSection extends StatelessWidget {
  const ExpandableSection({
    super.key,
    required this.header,
    required this.childrenPadding,
    required this.heightFactor,
    this.child,
  });

  final Widget header;
  final EdgeInsetsGeometry childrenPadding;
  final double heightFactor;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        header,
        Padding(
          padding: childrenPadding,
          child: ClipRect(
            child: Align(
              heightFactor: heightFactor,
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}
