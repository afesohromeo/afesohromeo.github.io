import 'package:portfolio/portfolio.dart';

class FrenchStrings extends Strings {
  const FrenchStrings();

  @override
  String get languageCode => 'fr';
  @override
  String get locale => 'fr_FR';
  @override
  String get homePath => '/fr/';
  @override
  String get languageName => 'Français';

  @override
  String get pageTitle => 'Afesoh Romeo, développeur Flutter';
  @override
  String get pageDescription =>
      'Développeur Flutter : applications mobiles, Dart full-stack avec '
      'Serverpod, et outils open source pour les développeurs Flutter.';

  @override
  String get privacyPath => '/fr/pluslocate/privacy/';
  @override
  String get privacyTitle => 'Politique de confidentialité de PlusLocate';
  @override
  String get privacyDescription =>
      "Ce que l'application PlusLocate utilise, où vont ces informations et vos choix. "
      'Pas de compte, pas de publicité, et vos lieux restent sur votre téléphone.';

  @override
  String get eyebrow => 'Développeur Flutter · Mobile et Dart full-stack';
  @override
  String get headlineStart => 'Je crée des applications Flutter,';
  @override
  String get headlineEnd => 'et des outils open source pour les développeurs Flutter.';
  @override
  List<String> get introPoints => const [
    'Applications mobiles en production',
    'Dart full-stack avec Serverpod',
    'Outils de développement assisté par IA',
  ];

  @override
  String get emailMeLabel => "M'écrire";
  @override
  String get copyEmailLabel => "Copier l'adresse";
  @override
  String get emailCopiedLabel => 'Adresse copiée';
  @override
  String get cvLabel => 'CV';

  @override
  String get stageHeading => "Applications que j'ai créées";
  @override
  String get projectChoiceLabel => 'Choisir un projet';
  @override
  String get problemLabel => 'Problème';
  @override
  String get builtLabel => 'Réalisation';
  @override
  String get resultLabel => 'Résultat';
  @override
  String get highlightsLabel => 'Points clés';
  @override
  String get stackLabel => 'Technologies';
  @override
  String get liveLinkLabel => "Ouvrir l'application";
  @override
  String get pauseLabel => 'Mettre le diaporama en pause';
  @override
  String get playLabel => 'Relancer le diaporama';
  @override
  String slideLabel(int number, int total) => 'Image $number sur $total';
  @override
  String screenAlt(String projectName, Screen screen) => switch (screen) {
    Screen.web => '$projectName sur le web',
    Screen.phone => '$projectName sur un téléphone',
  };

  @override
  String get toolsHeading => 'Outils pour développeurs';
  @override
  String get toolsIntro => 'Des projets que je publie et maintiens sur GitHub, prêts à installer.';
  @override
  String get copyCommandLabel => 'Copier';
  @override
  String get commandCopiedLabel => 'Copié';

  @override
  ToolText tool(ToolId id) => switch (id) {
    ToolId.flutterBlocSkills => const ToolText(
      summary:
          "Des skills d'agent pour les applications Flutter construites avec flutter_bloc : "
          "workflow de fonctionnalité, gestion des erreurs d'API, backend Serverpod 4 et "
          'revue de code.',
      facts: '4 skills · chacune testée avant et après · licence MIT',
    ),
    ToolId.flutterBlocKit => const ToolText(
      summary:
          'Un modèle de départ pour les applications Flutter : architecture en couches, '
          "flutter_bloc et Freezed, Dio ou Serverpod, et des standards d'ingénierie écrits "
          'pour les développeurs et les agents IA.',
      facts: '134 tests · 51 règles · modèle GitHub · licence MIT',
    ),
  };

  @override
  String get shippedHeading => 'Aussi publiées sur Google Play';
  @override
  String get builtWithLabel => 'Construit avec Jaspr, en Dart.';
  @override
  String get sourceLinkLabel => 'Code source sur GitHub';

  @override
  String get viewSourceLabel => 'Voir le code';
  @override
  String get sourcePanelLabel => 'Le code de cette section';
  @override
  String sourceLinesLabel(int first, int last) => 'lignes $first à $last';

  @override
  ProjectText project(ProjectId id) => switch (id) {
    ProjectId.plotwatch => const ProjectText(
      kind: 'Dart full-stack',
      problem: "Ceux qui financent un chantier ne peuvent pas toujours s'y rendre.",
      built:
          'Une application Dart full-stack : Flutter, Serverpod 4, PostgreSQL. '
          'Chaque étape est prouvée par des photos vérifiées du chantier, puis '
          'validée par le propriétaire.',
      result:
          'En ligne sur le web. Réalisée pour le hackathon Serverpod, à partir '
          'de spécifications écrites et de tests.',
      highlights: [
        "Chaque photo du chantier est prise dans l'application et vérifiée de 8 façons : "
            'sur le chantier, GPS réel, non modifiée, à temps.',
        "Chaque étape liste les preuves demandées ; le propriétaire la valide ou demande "
            'des modifications.',
        "L'argent est suivi étape par étape : versé, dépensé, avec reçu, et ce qui reste.",
        'Les membres rejoignent le projet comme propriétaire, co-financeur ou chef de '
            'chantier, chacun avec ses droits.',
      ],
      slideCaptions: [
        "Sur le chantier, la photo est prise dans l'application. Sur le web, "
            'le propriétaire suit chaque étape.',
        "Chaque photo passe 8 contrôles avant que le propriétaire valide l'étape.",
        'Chaque dépense est enregistrée avec son reçu, étape par étape.',
        "Tout le projet en un coup d'œil, avec les dernières mises à jour.",
      ],
    ),
    ProjectId.pluslocate => const ProjectText(
      kind: 'Application mobile',
      problem: "Beaucoup de lieux n'ont pas d'adresse précise à partager.",
      built:
          "Une application Flutter qui trouve, enregistre et partage n'importe "
          'quel lieu sous forme de Plus Code, en anglais et en français.',
      result: 'Bientôt sur Google Play.',
      highlights: [
        'Transforme votre position, un point sur la carte ou un lieu recherché en Plus '
            'Code, prêt à copier.',
        'Partage un lieu en lien Google Maps, sur WhatsApp ou en QR code.',
        'Enregistre des lieux avec un nom, et en partage plusieurs à la fois dans un '
            'fichier PlusLocate.',
        'Sauvegarde et restaure vos lieux enregistrés.',
      ],
      slideCaptions: [
        "Un Plus Code donne une adresse précise à n'importe quel lieu.",
        'Votre position en Plus Code, prête à copier, enregistrer ou partager.',
        'Recherchez un lieu ou un Plus Code.',
        'Les lieux enregistrés, à partager un par un ou plusieurs à la fois.',
      ],
    ),
  };
}
