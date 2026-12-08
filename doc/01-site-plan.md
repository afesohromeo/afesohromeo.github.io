# Portfolio site: plan

> **Status:** approved by the developer on 2026-11-24.
> **For:** the developer, and any AI session continuing this work. Read this before changing the site.

## 1. What the site is

One page, in English and French, that shows two things at a glance: Flutter apps the developer built, and the open-source tools they publish for Flutter developers.

- **Opening:** the logo, the developer's own headline and intro line (D-8), and contact right there: email, GitHub, LinkedIn, and the CV download (PDF, English only). There's no separate contact page.
- **The stage:** a row of project buttons. Picking one changes the device beside it (a browser window with a phone for Plotwatch, a phone for PlusLocate) and the project's text: problem, what was built, result, highlights and stack, with a link to the live app. Each device plays a slideshow of 4 real screenshots.
- **Tools for developers:** terminal-style cards for flutter-bloc-skills and flutter_bloc_kit, each with its install command and a copy button.
- **Also shipped to Google Play:** a small strip of store links (SENNACARE, Aurore ERP, Data Central). There's no employer history.
- **Footer:** the logo, "Built with Jaspr, in Dart", and a link to this repo.
- **The signature, "View source":** a switch in the header that shows, under each section, the real Dart code behind it (D-4).

Left out on purpose: experience pages, a contact page, long text.

## 2. Decisions

| # | Decision | Why |
|---|----------|-----|
| D-1 | **Jaspr 0.23, static mode** (multi-page routing) | Dart, like the rest of the developer's work. Pages are built once as plain HTML, so they load fast and search engines read them; only the interactive parts (`@client` components) run code in the browser. Flutter Web was ruled out: slow first load, poor indexing. |
| D-2 | **English at `/`, French at `/fr/`**, each a real page | Both languages are indexed and each can be linked directly. The switch is a plain link. |
| D-3 | **All text in one `Strings` interface, with an English and a French implementation** | A missing French sentence is a compile error, so the languages can't drift apart. |
| D-4 | **View source shows the real files**, read when the site is built. Each panel shows one declaration, listed in `lib/content/source_views.dart`; the build fails if that declaration is missing or appears twice. `email_buttons.dart` is never shown (D-5) | What visitors see is always the code that runs, never a copy that goes stale. One declaration per section, not whole files: the files also hold their styles, which would bury the part worth reading. |
| D-5 | **The developer's personal email address never appears in the HTML**. It's assembled in the browser when someone clicks "Email me" or "Copy". The home pages show no email address at all. The PlusLocate contact address (`afesoh.apps@gmail.com`) appears on the privacy pages only (narrowed by the developer on 2026-12-04, D-16) | Robots that harvest addresses from pages can't collect the personal one. The apps address is a public contact by design: Google Play shows it on the listing too. Tests fail if the personal address appears anywhere, or any address on the home pages. |
| D-6 | **GitHub Pages, deployed by GitHub Actions on every merge to `main`** | Free. A `<user>.github.io` repo serves at the root address. Work happens on branches; merging publishes. |
| D-7 | **The 2022 Flutter starter files are removed**; the history is kept | They were an unused counter app. |
| D-8 | **Look: dark ground, the logo's gold as the accent**; Space Grotesk headings, Inter body, JetBrains Mono for code | Approved in the design mockup (2026-11-24). The headline and intro line were written by the developer on 2026-12-01 and rewritten on 2026-12-08 ("Flutter Engineer · Full-stack Dart", "I ship Flutter apps, and open-source tools."): every claim on the page must be true and checkable. Plotwatch links to its demo video since its free Serverpod Cloud hosting ended (2026-12-08). |
| D-9 | **Logo: the existing render, shown as a rounded badge** | The original Blender file may be lost. A render with a transparent background can replace the badge later. |
| D-10 | **Screenshots as a slideshow, not video** | Sharper and lighter, easy to update, and easy to swap for French versions. |
| D-11 | **Plotwatch is shown as a browser window with a phone over its corner**; each slide is one moment seen from both sides (the worker's phone, the owner's browser) | Plotwatch is used on both: photos are taken on the phone, stages are approved on the web. One picture tells that story. Chosen by the developer on 2026-11-25. |
| D-12 | **State is local (`StatefulComponent` + `setState`); content is const Dart models; no BLoC, no repositories** | The only state is what the visitor picked (project, slide). Nothing is loaded or saved. If the site ever needs remote data, fetch it at build time first, and add the app layers (model, repository, BLoC) only then. |
| D-13 | **Project text lives in `Strings` (D-3); everything else about a project (name, layout, slides, link) in `lib/content/projects.dart`.** Screenshot paths follow one naming rule | One place per kind of change: wording in `l10n/`, projects in `content/`. The naming rule lets a test check that every screenshot exists in both languages. |
| D-14 | **Tool cards show only facts a visitor can check in the tool's repository** (latest release, licence, counts from the README); versions are written in `lib/content/tools.dart` | The site must not claim what it can't show, such as how many people use a tool. Fetching versions at build time (D-12) can come later; for now, update `tools.dart` with each release. |
| D-15 | **Every file imports one barrel, `package:portfolio/portfolio.dart`**, built from a barrel per folder, as in PlusLocate and Plotwatch. Code that needs `dart:io` lives in an `_io.dart` file, exported by default, with a `_stub.dart` for the browser chosen by `if (dart.library.js_interop)` (Plotwatch's `maps_loader` pattern). `site_document.dart` stays outside the barrel, imported only by `main.server.dart` and the tests | Islands import the barrel too, and they're compiled for the browser, which has no `dart:io`. The real file must be the default because Jaspr's generator follows the default to decide whose styles reach the page. Tests enforce it: no relative imports, `dart:io` only in `_io.dart` files, and every styled file in the generated options. |
| D-16 | **The PlusLocate privacy policy lives on this site**, at `/pluslocate/privacy/` and `/fr/pluslocate/privacy/`, rendered from Markdown when the site is built. The text is written once, in PlusLocate's `PRIVACY.md` (English, a `---` rule, then French). The site keeps a copy, `content/pluslocate-privacy.md`, updated by `tool/privacy/sync_privacy.dart`; the CI fails if the copy differs from PlusLocate's `dev` branch | Google Play needs a public address for the policy. One text means the app's repository and the site can't disagree, and the copy means each published version is reviewed in a pull request here. Chosen by the developer on 2026-12-04 (PlusLocate's `doc/play-launch-plan.md`). |

## 3. Steps

| # | Step | Result |
|---|------|--------|
| 1 | Project set up, EN and FR pages, automatic publishing | A simple first page live at afesohromeo.github.io |
| 2 | Opening section, project buttons, device frames, real screenshots | The main part of the page, working |
| 3 | Tool cards, shipped-apps strip, footer, email | The page complete |
| 4 | View source | The signature feature |
| 5 | Design pass with the real content: movement, headline, details | The finished look |

Each step: tests first for the interactive parts, then the code, then `dart analyze` and the tests pass before the step is called done.

### Step 5 in detail (approved by the developer on 2026-12-01)

1. **Scope the contact row's styles.** `css('a, button')` nested under `.intro-contact .contact` produced `.intro-contact .contact a, button`: Jaspr adds the parent selector to the first part of a comma list only, so every button on the page got the pill style. A test checks that no section's style rule reaches outside its section.
2. **Keep "full-stack" whole in the eyebrow** on phones, as the headline already does.
3. **§1 matches the site** (no claims about who uses the tools).
4. **On phones, the screenshots come right after the project buttons**, before the project's text.
5. **On phones, the labels (Problem, Built…) sit above their text**, not beside it.
6. **Link previews:** Open Graph and Twitter card tags, and a canonical link, on each page.
7. **Preview images, 1200 × 630, English and French:** logo, name, the developer's headline, the site's address. Drawn from an HTML template in `tool/og/`, rendered by Chrome, so they can be made again.
8. **Movement:** 0.15 s colour and border fades on hover and focus, none under reduced motion. Nothing animates on scroll.

Not changed: the headline, the intro line, the sections.

## 4. Quality bar

- Keyboard access; text contrast at least 4.5:1.
- The slideshow stays still when the visitor's device asks for reduced motion.
- Page title, description, `hreflang` links between the two languages, and a preview image for links shared on LinkedIn or WhatsApp.
- Works at phone width with no sideways scrolling.

## 5. Content needed from the developer

| Item | Status |
|------|--------|
| Logo | Received: the WhatsApp render (`web/images/logo.jpg`) |
| PlusLocate: 4 phone screenshots, English and French (welcome, map, search with a result, saved) | Received (2026-11-26) |
| Plotwatch: 3–4 slides, each a phone screen and a web screen (1280 × 800) of the same moment, English and French (capture, verify, money, overview) | Received (2026-11-26) |
| CV, English PDF | Received 2026-11-27; served as `web/cv/Afesoh_Romeo_CV.pdf` |
| LinkedIn link | Received: https://www.linkedin.com/in/romeo-afesoh/ |
| The email address the site shows | Received; in `lib/components/email_buttons.dart` only, never in the HTML (D-5) |
| Google Play links for SENNACARE, Aurore ERP, Data Central | From the CV: `com.komcorp.sennacare`, `com.advanceItGroup.auroreErp`, `com.advanceItGroup.dataCentral` |
