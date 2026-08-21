// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/gallery_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchUrlWithErrorHandling(
  BuildContext context,
  Uri url,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final String invalidUrlMessage =
      GalleryLocalizations.of(context)!.demoInvalidURL;
  Object? error;
  StackTrace? stackTrace;

  try {
    if (!await canLaunchUrl(url)) {
      error = StateError('Could not launch $url');
    } else if (!await launchUrl(url)) {
      error = StateError('Could not launch $url');
    }
  } catch (exception, caughtStackTrace) {
    error = exception;
    stackTrace = caughtStackTrace;
  }

  if (error == null) {
    return;
  }

  FlutterError.reportError(
    FlutterErrorDetails(
      exception: error,
      stack: stackTrace ?? StackTrace.current,
      library: 'url launcher',
      context: ErrorDescription('while launching $url'),
    ),
  );

  if (!messenger.mounted) {
    return;
  }
  messenger.showSnackBar(
    SnackBar(
      content: Text('$invalidUrlMessage $url'),
    ),
  );
}
