/// Apps the developer worked on that are on Google Play, linked from the
/// strip under the tools (doc/01-site-plan.md §1). The links come from the CV.
library;

class ShippedApp {
  const ShippedApp({required this.name, required this.playUrl});

  final String name;
  final String playUrl;
}

const shippedApps = [
  ShippedApp(name: 'SENNACARE', playUrl: 'https://play.google.com/store/apps/details?id=com.komcorp.sennacare'),
  ShippedApp(
    name: 'Aurore ERP',
    playUrl: 'https://play.google.com/store/apps/details?id=com.advanceItGroup.auroreErp',
  ),
  ShippedApp(
    name: 'Data Central',
    playUrl: 'https://play.google.com/store/apps/details?id=com.advanceItGroup.dataCentral',
  ),
];
