/// The site's public address, used for links search engines follow.
const siteUrl = 'https://afesohromeo.github.io';

/// The developer's GitHub profile, linked from the opening.
const githubUrl = 'https://github.com/afesohromeo';

/// The developer's LinkedIn profile, linked from the opening.
const linkedinUrl = 'https://www.linkedin.com/in/romeo-afesoh/';

/// This site's own repository: linked from the footer, and from each View
/// source panel to the lines it shows.
const sourceUrl = 'https://github.com/afesohromeo/afesohromeo.github.io';

/// The CV, served from `web/cv/` (English only, doc/01-site-plan.md §1).
const cvPath = '/cv/Afesoh_Romeo_CV.pdf';

/// The image shown when a page's link is shared, such as on LinkedIn or
/// WhatsApp: 1200 × 630, one per language, made from `tool/preview/`.
String previewImagePath(String languageCode) => '/images/preview-$languageCode.png';
