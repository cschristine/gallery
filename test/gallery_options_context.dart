// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/gallery_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallery/data/gallery_options.dart';

/// Pumps a minimal widget tree providing [GalleryOptions] and the gallery
/// localizations, and returns a [BuildContext] below them.
///
/// Used to unit test helpers which read their input from the widget tree.
Future<BuildContext> pumpWithOptions(
  WidgetTester tester, {
  double? textScaleFactor,
  CustomTextDirection customTextDirection = CustomTextDirection.localeBased,
  Locale locale = const Locale('en'),
  MediaQueryData? mediaQuery,
}) async {
  late BuildContext capturedContext;
  final child = Builder(builder: (context) {
    capturedContext = context;
    return const SizedBox();
  });

  await tester.pumpWidget(ModelBinding(
    initialModel: GalleryOptions(
      themeMode: ThemeMode.system,
      textScaleFactor: textScaleFactor,
      customTextDirection: customTextDirection,
      locale: locale,
      timeDilation: 1,
      platform: TargetPlatform.android,
      isTestMode: true,
    ),
    child: MaterialApp(
      localizationsDelegates: GalleryLocalizations.localizationsDelegates,
      supportedLocales: GalleryLocalizations.supportedLocales,
      locale: locale,
      home: mediaQuery == null
          ? child
          : MediaQuery(data: mediaQuery, child: child),
    ),
  ));
  await tester.pumpAndSettle();

  return capturedContext;
}
