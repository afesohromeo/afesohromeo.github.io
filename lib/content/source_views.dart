import 'package:portfolio/portfolio.dart';

// The code View source shows under each section (doc/01-site-plan.md, D-4).
// One meaningful declaration per section, not whole files: the files also
// hold their styles, which would bury the part worth reading.
//
// Never point one at `lib/components/email_buttons.dart`: it holds the two
// halves of the email address, which must never reach the HTML (D-5).

/// The opening: the stage that switches projects with local state (D-12).
const introSource = SourceRef(
  path: 'lib/components/stage/project_stage.dart',
  declaration: 'Component build(BuildContext context) {',
);

/// The tools: one terminal-style card.
const toolsSource = SourceRef(path: 'lib/components/tools_section.dart', declaration: 'Component _card(Tool tool) {');

/// The Google Play strip.
const shippedSource = SourceRef(
  path: 'lib/components/shipped_strip.dart',
  declaration: 'Component build(BuildContext context) {',
);
