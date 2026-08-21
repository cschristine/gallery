// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

/// Provides the shared shell for Reply pages.
class ReplyPageShell extends StatelessWidget {
  const ReplyPageShell({
    super.key,
    this.scrollPadding,
    required this.child,
  });

  final EdgeInsetsGeometry? scrollPadding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SizedBox(
          height: double.infinity,
          child: Material(
            color: Theme.of(context).cardColor,
            child: SingleChildScrollView(
              padding: scrollPadding,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
