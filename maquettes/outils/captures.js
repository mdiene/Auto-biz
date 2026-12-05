// Captures des maquettes auto-biz v0 (Playwright, Chromium, deviceScaleFactor 2).
// Usage : node captures.js            → mode nuit, dans maquettes/captures/
//         THEME=jour node captures.js → mode jour, dans maquettes/captures/jour/ (suffixe -jour)
// Toutes les captures sont au viewport (1440×900 bureau, 390×844 mobile) : plus de pleine page.
// Les pages longues sont découpées en vues. Le bandeau « Maquette v0 » reste sur les captures
// d'écran ; la planche de présentation est capturée en ?presentation=1 (sa mention reste visible).
// Contrôles : erreurs console, débordement à 390 et 1440 px, prefers-reduced-motion.
const { chromium } = require('playwright');
const path = require('path');
const fs = require('fs');

const RACINE = path.resolve(__dirname, '..');
const THEME = process.env.THEME === 'jour' ? 'jour' : 'nuit';
const SORTIE = THEME === 'jour' ? path.join(RACINE, 'captures', 'jour') : path.join(RACINE, 'captures');
const nom = f => THEME === 'jour' ? f.replace(/\.png$/, '-jour.png') : f;
fs.mkdirSync(SORTIE, { recursive: true });
const url = (p, extra = '') => 'file://' + path.join(RACINE, p) + '?theme=' + THEME + extra;

const PAGES = [
  'site-public/index.html', 'site-public/fiche-vehicule.html', 'site-public/location.html',
  'espace-client/suivi-import.html', 'back-office/tableau-de-bord.html', 'back-office/parc.html',
  'back-office/ventes.html', 'back-office/locations.html', 'back-office/clients.html',
  'back-office/finances.html', 'back-office/personnel.html', 'mobile/app-terrain.html',
  'index.html', 'presentation.html'
];
const attendre = ms => new Promise(r => setTimeout(r, ms));
const bureau = { w: 1440, h: 900 }, mobile = { w: 390, h: 844 };
const manquantes = new Set(); // photos attendues dans maquettes/photos/ mais absentes

async function reveler(page) {
  await page.evaluate(async () => {
    const h = document.documentElement.scrollHeight;
    for (let y = 0; y < h; y += Math.round(innerHeight * .6)) { scrollTo(0, y); await new Promise(r => setTimeout(r, 80)); }
    scrollTo(0, 0);
  });
  await attendre(300);
  await page.evaluate(() => document.querySelectorAll('.revele, .frise').forEach(e => e.classList.add('vu')));
  await attendre(2000);
}

async function ouvrir(browser, p, vp, journal, extra) {
  const ctx = await browser.newContext({ viewport: { width: vp.w, height: vp.h }, deviceScaleFactor: 2 });
  const page = await ctx.newPage();
  page.on('console', m => { if (m.type() === 'error' && m.text() !== 'Failed to load resource: net::ERR_FILE_NOT_FOUND') journal.push(`console: ${m.text()}`); });
  page.on('requestfailed', r => { const u = decodeURI(r.url()); if (u.includes('/maquettes/photos/')) manquantes.add(path.basename(u)); else journal.push(`fichier introuvable : ${u}`); });
  page.on('pageerror', e => journal.push(`pageerror: ${e.message}`));
  await page.goto(url(p, extra), { waitUntil: 'load' });
  return { ctx, page };
}

// Fait défiler pour amener un élément sous l'en-tête collant
const viser = (sel, decalage = 90) => async page => {
  await page.evaluate(([s, d]) => { const el = document.querySelector(s); scrollTo(0, el.getBoundingClientRect().top + scrollY - d); }, [sel, decalage]);
  await attendre(600);
};

(async () => {
  const browser = await chromium.launch();
  const bilan = {};

  // 1) Contrôles : erreurs et débordement à 390 px et 1440 px
  for (const p of PAGES) {
    bilan[p] = { erreurs: [] };
    for (const vp of [mobile, bureau]) {
      const journal = [];
      const { ctx, page } = await ouvrir(browser, p, vp, journal);
      await reveler(page);
      if (p === 'site-public/location.html') for (let i = 0; i < 4; i++) { await page.click('#suiv'); await attendre(150); }
      const deb = await page.evaluate(() => {
        document.body.style.overflowX = 'visible'; document.documentElement.style.overflowX = 'visible';
        return document.documentElement.scrollWidth;
      });
      bilan[p]['scrollWidth' + vp.w] = deb;
      // BK-012 : toute image doit venir de maquettes/photos/ (aucune source externe)
      const horsDossier = await page.evaluate(r => [...document.images].map(i => i.src).filter(s => !s.startsWith('file://' + r + '/photos/')), RACINE);
      if (horsDossier.length) journal.push('img hors de maquettes/photos/ : ' + horsDossier.join(', '));
      bilan[p].erreurs.push(...journal);
      await ctx.close();
    }
  }

  // 1b) prefers-reduced-motion : contenu visible sans défilement, aucune animation en cours
  for (const p of PAGES) {
    const ctx = await browser.newContext({ viewport: { width: 1440, height: 900 }, reducedMotion: 'reduce' });
    const page = await ctx.newPage();
    await page.goto(url(p), { waitUntil: 'load' });
    await attendre(300);
    bilan[p].reduit = await page.evaluate(() => ({
      caches: [...document.querySelectorAll('.revele')].filter(e => getComputedStyle(e).opacity !== '1').length,
      anims: document.getAnimations().filter(a => a.playState === 'running').length
    }));
    await ctx.close();
  }

  // 2) Captures au viewport
  const cap = async (fichier, p, vp, { avant, element, extra = '' } = {}) => {
    const journal = [];
    const { ctx, page } = await ouvrir(browser, p, vp, journal, extra);
    await reveler(page);
    if (avant) await avant(page);
    await page.evaluate(() => document.activeElement && document.activeElement.blur && document.activeElement.blur());
    const cible = path.join(SORTIE, nom(fichier));
    if (element) await page.locator(element.sel).nth(element.n).screenshot({ path: cible });
    else await page.screenshot({ path: cible });
    if (journal.length) bilan[p].erreurs.push(...journal);
    await ctx.close();
  };

  await cap('01-accueil-bureau.png', 'site-public/index.html', bureau);
  await cap('02-accueil-mobile.png', 'site-public/index.html', mobile);
  await cap('03-accueil-catalogue-bureau.png', 'site-public/index.html', bureau, { avant: viser('#catalogue', 110) });
  await cap('04-fiche-vehicule-haut.png', 'site-public/fiche-vehicule.html', bureau);
  await cap('04b-fiche-vehicule-defauts-inspection.png', 'site-public/fiche-vehicule.html', bureau, { avant: viser('#titre-defauts', 150) });
  await cap('05-fiche-vehicule-mobile.png', 'site-public/fiche-vehicule.html', mobile);
  await cap('05b-fiche-vehicule-mobile-achat.png', 'site-public/fiche-vehicule.html', mobile, { avant: viser('.achat', 120) });
  await cap('06-location-etapes-bureau.png', 'site-public/location.html', bureau, { avant: async page => { await page.click('#suiv'); await attendre(700); } });
  await cap('06b-location-recapitulatif-bureau.png', 'site-public/location.html', bureau, { avant: async page => {
    for (let i = 0; i < 4; i++) { await page.click('#suiv'); await attendre(250); }
    await page.evaluate(() => scrollTo(0, 0)); await attendre(600);
  } });
  await cap('07-suivi-import-haut.png', 'espace-client/suivi-import.html', bureau);
  await cap('07b-suivi-import-couts-paiements.png', 'espace-client/suivi-import.html', bureau, { avant: viser('#t-suivi', 40) });
  await cap('08-back-office-tableau-de-bord.png', 'back-office/tableau-de-bord.html', bureau);
  await cap('08b-back-office-planning-pipeline.png', 'back-office/tableau-de-bord.html', bureau, { avant: viser('#planning', 84) });
  await cap('09-app-terrain-patron.png', 'mobile/app-terrain.html', bureau, { element: { sel: 'figure.tel', n: 0 } });
  await cap('09b-app-terrain-etat-des-lieux.png', 'mobile/app-terrain.html', bureau, { element: { sel: 'figure.tel', n: 1 } });
  await cap('09c-app-terrain-chauffeur.png', 'mobile/app-terrain.html', bureau, { element: { sel: 'figure.tel', n: 2 } });
  await cap('10-sommaire.png', 'index.html', bureau);
  await cap('11-presentation-planche.png', 'presentation.html', bureau, { extra: '&presentation=1', avant: async () => attendre(2500) });
  await cap('11b-presentation-details.png', 'presentation.html', bureau, { extra: '&presentation=1', avant: async page => { await attendre(2500); await viser('#t2', 40)(page); } });
  await cap('11c-presentation-ecrans.png', 'presentation.html', bureau, { extra: '&presentation=1', avant: async page => { await attendre(3500); await viser('#t4', 40)(page); } });
  await cap('12-back-office-parc.png', 'back-office/parc.html', bureau);
  await cap('13-back-office-ventes.png', 'back-office/ventes.html', bureau);
  await cap('14-back-office-locations-planning.png', 'back-office/locations.html', bureau);
  await cap('14b-back-office-locations-etat-des-lieux-caution.png', 'back-office/locations.html', bureau, { avant: viser('.bas', 330) });
  await cap('15-back-office-clients.png', 'back-office/clients.html', bureau);
  await cap('16-back-office-finances.png', 'back-office/finances.html', bureau);
  await cap('17-back-office-personnel.png', 'back-office/personnel.html', bureau);

  await browser.close();
  bilan.photosManquantes = [...manquantes].sort();
  // Chaque photo présente doit figurer dans CREDITS.md
  const dossier = path.join(RACINE, 'photos');
  if (fs.existsSync(dossier)) {
    const credits = fs.existsSync(path.join(dossier, 'CREDITS.md')) ? fs.readFileSync(path.join(dossier, 'CREDITS.md'), 'utf8') : '';
    bilan.photosSansCredit = fs.readdirSync(dossier).filter(f => /\.(webp|jpe?g|png|avif)$/i.test(f) && !credits.includes(f));
  }
  console.log(JSON.stringify(bilan, null, 1));
})().catch(e => { console.error(e); process.exit(1); });
