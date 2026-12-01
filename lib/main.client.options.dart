// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:portfolio/components/stage/project_stage.dart'
    deferred as _project_stage;
import 'package:portfolio/components/copy_command.dart'
    deferred as _copy_command;
import 'package:portfolio/components/email_buttons.dart'
    deferred as _email_buttons;
import 'package:portfolio/components/view_source_toggle.dart'
    deferred as _view_source_toggle;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'copy_command': ClientLoader(
      (p) => _copy_command.CopyCommand(
        command: p['command'] as String,
        languageCode: p['languageCode'] as String,
      ),
      loader: _copy_command.loadLibrary,
    ),
    'email_buttons': ClientLoader(
      (p) => _email_buttons.EmailButtons(
        languageCode: p['languageCode'] as String,
      ),
      loader: _email_buttons.loadLibrary,
    ),
    'project_stage': ClientLoader(
      (p) => _project_stage.ProjectStage(
        languageCode: p['languageCode'] as String,
      ),
      loader: _project_stage.loadLibrary,
    ),
    'view_source_toggle': ClientLoader(
      (p) => _view_source_toggle.ViewSourceToggle(
        languageCode: p['languageCode'] as String,
      ),
      loader: _view_source_toggle.loadLibrary,
    ),
  },
);
