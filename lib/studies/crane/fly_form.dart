// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:gallery/studies/crane/backlayer.dart';
import 'package:gallery/studies/crane/crane_form.dart';

class FlyForm extends BackLayerItem {
  const FlyForm({super.key}) : super(index: 0);

  @override
  State<FlyForm> createState() => _FlyFormState();
}

class _FlyFormState extends CraneFormState<FlyForm> {
  @override
  String get restorationId => 'fly_form';

  @override
  List<CraneFormField> get fields => [
        CraneFormField(
          iconData: Icons.person,
          title: (localizations) => localizations.craneFormTravelers,
        ),
        CraneFormField(
          iconData: Icons.place,
          title: (localizations) => localizations.craneFormOrigin,
        ),
        CraneFormField(
          iconData: Icons.airplanemode_active,
          title: (localizations) => localizations.craneFormDestination,
        ),
        CraneFormField(
          iconData: Icons.date_range,
          title: (localizations) => localizations.craneFormDates,
        ),
      ];
}
