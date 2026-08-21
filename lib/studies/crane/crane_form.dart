// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/gallery_localizations.dart';
import 'package:gallery/studies/crane/backlayer.dart';
import 'package:gallery/studies/crane/header_form.dart';

/// Describes a field in a Crane form.
class CraneFormField {
  const CraneFormField({
    required this.iconData,
    required this.title,
  });

  final IconData iconData;
  final String Function(GalleryLocalizations) title;
}

/// Provides shared state restoration and rendering for a Crane form.
abstract class CraneFormState<T extends BackLayerItem> extends State<T>
    with RestorationMixin {
  static const _controllerIds = <String>[
    'diner_controller',
    'date_controller',
    'time_controller',
    'location_controller',
  ];

  List<CraneFormField> get fields;

  late final List<RestorableTextEditingController> _controllers = [
    for (var index = 0; index < fields.length; index++)
      RestorableTextEditingController(),
  ];

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    for (var index = 0; index < _controllers.length; index++) {
      registerForRestoration(_controllers[index], _controllerIds[index]);
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = GalleryLocalizations.of(context)!;
    return HeaderForm(
      fields: [
        for (var index = 0; index < fields.length; index++)
          HeaderFormField(
            index: index,
            iconData: fields[index].iconData,
            title: fields[index].title(localizations),
            textController: _controllers[index].value,
          ),
      ],
    );
  }
}
