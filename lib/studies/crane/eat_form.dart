// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:gallery/studies/crane/backlayer.dart';
import 'package:gallery/studies/crane/crane_form.dart';

class EatForm extends BackLayerItem {
  const EatForm({super.key}) : super(index: 2);

  @override
  State<EatForm> createState() => _EatFormState();
}

class _EatFormState extends CraneFormState<EatForm> {
  @override
  String get restorationId => 'eat_form';

  @override
  List<CraneFormField> get fields => [
        CraneFormField(
          iconData: Icons.person,
          title: (localizations) => localizations.craneFormDiners,
        ),
        CraneFormField(
          iconData: Icons.date_range,
          title: (localizations) => localizations.craneFormDate,
        ),
        CraneFormField(
          iconData: Icons.access_time,
          title: (localizations) => localizations.craneFormTime,
        ),
        CraneFormField(
          iconData: Icons.restaurant_menu,
          title: (localizations) => localizations.craneFormLocation,
        ),
      ];
}
