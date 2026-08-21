// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallery/constants.dart';
import 'package:gallery/data/gallery_options.dart';
import 'package:gallery/layout/text_scale.dart';

import '../gallery_options_context.dart';

void main() {
  testWidgets('text scales below one are not reduced or capped',
      (tester) async {
    final context = await pumpWithOptions(tester, textScaleFactor: 0.8);

    expect(reducedTextScale(context), 1.0);
    expect(cappedTextScale(context), 1.0);
  });

  testWidgets('the normal text scale is unchanged', (tester) async {
    final context = await pumpWithOptions(tester, textScaleFactor: 1.0);

    expect(reducedTextScale(context), 1.0);
    expect(cappedTextScale(context), 1.0);
  });

  testWidgets('large text scales grow at half the rate when reduced',
      (tester) async {
    final context = await pumpWithOptions(tester, textScaleFactor: 2.0);

    expect(reducedTextScale(context), 1.5);
    expect(cappedTextScale(context), 2.0);
  });

  testWidgets('huge text scales grow at half the rate when reduced',
      (tester) async {
    final context = await pumpWithOptions(tester, textScaleFactor: 3.0);

    expect(reducedTextScale(context), 2.0);
    expect(cappedTextScale(context), 3.0);
  });

  testWidgets('the system text scale option falls back to the media query',
      (tester) async {
    final context = await pumpWithOptions(
      tester,
      textScaleFactor: systemTextScaleFactorOption,
      mediaQuery: const MediaQueryData(textScaleFactor: 2.0),
    );

    expect(GalleryOptions.of(context).textScaleFactor(context), 2.0);
    expect(
      GalleryOptions.of(context).textScaleFactor(context, useSentinel: true),
      systemTextScaleFactorOption,
    );
    expect(reducedTextScale(context), 1.5);
    expect(cappedTextScale(context), 2.0);
  });
}
