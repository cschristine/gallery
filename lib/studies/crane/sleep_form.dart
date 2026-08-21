// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:gallery/studies/crane/backlayer.dart';
import 'package:gallery/studies/crane/crane_form.dart';

class SleepForm extends BackLayerItem {
  const SleepForm({super.key}) : super(index: 1);

  @override
  State<SleepForm> createState() => _SleepFormState();
}

class _SleepFormState extends CraneFormState<SleepForm> {
  @override
  String get restorationId => 'sleep_form';

  @override
  List<CraneFormField> get fields => [
        CraneFormField(
          iconData: Icons.person,
          title: (localizations) => localizations.craneFormTravelers,
        ),
        CraneFormField(
          iconData: Icons.date_range,
          title: (localizations) => localizations.craneFormDates,
        ),
        CraneFormField(
          iconData: Icons.hotel,
          title: (localizations) => localizations.craneFormLocation,
        ),
      ];
}
