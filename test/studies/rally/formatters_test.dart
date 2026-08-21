// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallery/studies/rally/formatters.dart';

import '../../gallery_options_context.dart';

void main() {
  testWidgets('the locale comes from the gallery options', (tester) async {
    final context = await pumpWithOptions(tester, locale: const Locale('en'));

    expect(locale(context), 'en');
  });

  testWidgets('usdWithSignFormat formats amounts as dollars', (tester) async {
    final context = await pumpWithOptions(tester);

    expect(usdWithSignFormat(context).format(1234.567), '\$1,234.57');
    expect(usdWithSignFormat(context).format(-42), '-\$42.00');
    expect(
      usdWithSignFormat(context, decimalDigits: 0).format(1234.56),
      '\$1,235',
    );
  });

  testWidgets('percentFormat formats fractions as percentages', (tester) async {
    final context = await pumpWithOptions(tester);

    expect(percentFormat(context).format(0.1234), '12.34%');
    expect(percentFormat(context, decimalDigits: 0).format(0.5), '50%');
  });

  testWidgets('dates are formatted according to the locale', (tester) async {
    final context = await pumpWithOptions(tester);
    final date = DateTime(2019, 2, 9);

    expect(shortDateFormat(context).format(date), '2/9/2019');
    expect(longDateFormat(context).format(date), 'February 9, 2019');
    expect(dateFormatAbbreviatedMonthDay(context).format(date), 'Feb 9');
    expect(dateFormatMonthYear(context).format(date), 'Feb 2019');
  });
}
