// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

import 'package:gallery/layout/adaptive.dart';

class PageStatus extends InheritedWidget {
  const PageStatus({
    super.key,
    required this.cartController,
    required this.menuController,
    required super.child,
  });

  final AnimationController cartController;
  final AnimationController menuController;

  static PageStatus? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<PageStatus>();
  }

  @override
  bool updateShouldNotify(PageStatus oldWidget) =>
      oldWidget.cartController != cartController ||
      oldWidget.menuController != menuController;
}

bool productPageIsVisible(BuildContext context) {
  return _cartControllerOf(context).isDismissed &&
      (_menuControllerOf(context).isCompleted || isDisplayDesktop(context));
}

bool menuPageIsVisible(BuildContext context) {
  return _cartControllerOf(context).isDismissed &&
      (_menuControllerOf(context).isDismissed || isDisplayDesktop(context));
}

bool cartPageIsVisible(BuildContext context) {
  return _cartControllerOf(context).isCompleted;
}

AnimationController _cartControllerOf(BuildContext context) {
  return PageStatus.of(context)!.cartController;
}

AnimationController _menuControllerOf(BuildContext context) {
  return PageStatus.of(context)!.menuController;
}

/// Rebuilds when the Shrine cart or menu animation changes.
class PageStatusBuilder extends StatelessWidget {
  const PageStatusBuilder({
    super.key,
    required this.builder,
    this.listenToMenu = false,
    this.child,
  });

  final TransitionBuilder builder;

  /// Whether to also listen for changes to the menu animation.
  final bool listenToMenu;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _cartControllerOf(context),
      builder: (context, child) {
        if (!listenToMenu) {
          return builder(context, child);
        }
        return AnimatedBuilder(
          animation: _menuControllerOf(context),
          builder: builder,
          child: child,
        );
      },
      child: child,
    );
  }
}
