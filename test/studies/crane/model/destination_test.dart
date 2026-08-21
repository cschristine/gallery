// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:gallery/data/gallery_options.dart';
import 'package:gallery/studies/crane/model/destination.dart';

import '../../../gallery_options_context.dart';

void main() {
  const fly = FlyDestination(
    id: 3,
    destination: 'Mali',
    assetSemanticLabel: 'Mali',
    stops: 1,
    duration: Duration(hours: 16, minutes: 12),
  );

  const directFly = FlyDestination(
    id: 4,
    destination: 'Bali',
    assetSemanticLabel: 'Bali',
    stops: 0,
  );

  const sleep = SleepDestination(
    id: 5,
    destination: 'Malé',
    assetSemanticLabel: 'Malé',
    total: 1042,
  );

  const eat = EatDestination(
    id: 6,
    destination: 'Napa',
    assetSemanticLabel: 'Napa',
    total: 1,
  );

  test('asset names are derived from the destination type and id', () {
    expect(fly.assetName, 'crane/destinations/fly_3.jpg');
    expect(sleep.assetName, 'crane/destinations/sleep_5.jpg');
    expect(eat.assetName, 'crane/destinations/eat_6.jpg');
    expect(fly.imageAspectRatio, 1);
    expect(fly.toString(), 'Mali (id=3)');
  });

  testWidgets('fly subtitles combine the stops and the flight duration',
      (tester) async {
    final context = await pumpWithOptions(tester);

    expect(fly.subtitle(context), '1 stop · 16h 12m');
    expect(fly.subtitleSemantics(context), '1 stop, 16h 12m');
  });

  testWidgets('fly subtitles omit the duration when there is none',
      (tester) async {
    final context = await pumpWithOptions(tester);

    expect(directFly.subtitle(context), 'Nonstop');
    expect(directFly.subtitleSemantics(context), 'Nonstop');
  });

  testWidgets('fly subtitles are reversed in right-to-left locales',
      (tester) async {
    final context = await pumpWithOptions(
      tester,
      customTextDirection: CustomTextDirection.rtl,
    );

    expect(fly.subtitle(context), '16h 12m · 1 stop');
  });

  testWidgets('sleep and eat subtitles are pluralized', (tester) async {
    final context = await pumpWithOptions(tester);

    expect(sleep.subtitle(context), '1042 Available Properties');
    expect(eat.subtitle(context), '1 Restaurant');
  });
}
