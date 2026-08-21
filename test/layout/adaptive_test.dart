// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallery/layout/adaptive.dart';
import 'package:gallery/layout/letter_spacing.dart';

void main() {
  /// Pumps a widget with the given [MediaQueryData] and returns its context.
  Future<BuildContext> contextWith(
    WidgetTester tester,
    MediaQueryData mediaQuery,
  ) async {
    late BuildContext capturedContext;
    await tester.pumpWidget(MediaQuery(
      data: mediaQuery,
      child: Builder(builder: (context) {
        capturedContext = context;
        return const SizedBox();
      }),
    ));
    return capturedContext;
  }

  testWidgets('small windows are not desktop', (tester) async {
    final context =
        await contextWith(tester, const MediaQueryData(size: Size(500, 800)));

    expect(isDisplayDesktop(context), false);
    expect(isDisplaySmallDesktop(context), false);
    expect(isDisplayFoldable(context), false);
  });

  testWidgets('medium windows are small desktop', (tester) async {
    final context =
        await contextWith(tester, const MediaQueryData(size: Size(1100, 800)));

    expect(isDisplayDesktop(context), true);
    expect(isDisplaySmallDesktop(context), true);
  });

  testWidgets('large windows are desktop but not small desktop',
      (tester) async {
    final context =
        await contextWith(tester, const MediaQueryData(size: Size(1600, 900)));

    expect(isDisplayDesktop(context), true);
    expect(isDisplaySmallDesktop(context), false);
  });

  testWidgets('a vertical hinge makes the display foldable', (tester) async {
    final context = await contextWith(
      tester,
      const MediaQueryData(
        size: Size(1400, 900),
        displayFeatures: [
          DisplayFeature(
            bounds: Rect.fromLTWH(690, 0, 20, 900),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.postureFlat,
          ),
        ],
      ),
    );

    expect(isDisplayFoldable(context), true);
    // A foldable display is never treated as desktop, even when it is wide.
    expect(isDisplayDesktop(context), false);
  });

  testWidgets('a horizontal hinge is ignored', (tester) async {
    final context = await contextWith(
      tester,
      const MediaQueryData(
        size: Size(1400, 900),
        displayFeatures: [
          DisplayFeature(
            bounds: Rect.fromLTWH(0, 440, 1400, 20),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.postureFlat,
          ),
        ],
      ),
    );

    expect(isDisplayFoldable(context), false);
    expect(isDisplayDesktop(context), true);
  });

  testWidgets('a fold is not a hinge', (tester) async {
    final context = await contextWith(
      tester,
      const MediaQueryData(
        size: Size(1400, 900),
        displayFeatures: [
          DisplayFeature(
            bounds: Rect.fromLTWH(690, 0, 20, 900),
            type: DisplayFeatureType.fold,
            state: DisplayFeatureState.postureFlat,
          ),
        ],
      ),
    );

    expect(isDisplayFoldable(context), false);
  });

  test('letterSpacingOrNone passes the spacing through outside of the web', () {
    expect(letterSpacingOrNone(1.5), 1.5);
    expect(letterSpacingOrNone(0), 0);
  });
}
