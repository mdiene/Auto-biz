/* auto-biz · maquettes v0 · bascule mode nuit / mode jour, et mode présentation.
   Nuit par défaut. ?theme=jour (ou nuit) dans l'URL l'emporte ; sinon le choix mémorisé par le bouton.
   ?presentation=1 masque le bandeau « Maquette v0 » et les mentions techniques (pour les planches) ;
   sans ce paramètre, le bandeau reste affiché.
   Chargé en tête de page pour éviter le flash ; aucune ressource externe. */
(function () {
  var CLE = 'autobiz-theme';
  var d = document.documentElement;
  var params = new URLSearchParams(location.search);
  var parametre = params.get('theme');
  var presentation = params.get('presentation') === '1';
  if (presentation) d.setAttribute('data-presentation', '1');
  var memoire = null;
  try { memoire = localStorage.getItem(CLE); } catch (e) { /* stockage indisponible (file://, mode privé) */ }
  var theme = (parametre === 'jour' || parametre === 'nuit') ? parametre : (memoire === 'jour' ? 'jour' : 'nuit');

  var appliquer = function (t) {
    if (t === 'jour') d.setAttribute('data-theme', 'jour'); else d.removeAttribute('data-theme');
  };
  appliquer(theme);
  var morceaux = location.pathname.split('/').filter(Boolean).slice(-2);
  d.setAttribute('data-page', morceaux.join('-').replace(/\.html$/, ''));

  // Propage ?theme=jour et ?presentation=1 aux liens internes vers d'autres maquettes
  var propager = function (t) {
    document.querySelectorAll('a[href$=".html"], a[href*=".html#"], a[href*=".html?"]').forEach(function (a) {
      var h = a.getAttribute('href');
      if (/^[a-z]+:/i.test(h) || a.hasAttribute('data-sans-propagation')) return;
      var base = h.split('#')[0].split('?')[0], ancre = h.indexOf('#') >= 0 ? h.slice(h.indexOf('#')) : '';
      var q = [];
      if (t === 'jour') q.push('theme=jour');
      if (presentation) q.push('presentation=1');
      a.setAttribute('href', base + (q.length ? '?' + q.join('&') : '') + ancre);
    });
  };

  document.addEventListener('DOMContentLoaded', function () {
    var hote = document.querySelector('.bandeau-maquette');
    if (!hote) { if (theme === 'jour' || presentation) propager(theme); return; }
    var b = document.createElement('button');
    b.type = 'button';
    b.className = 'bouton-theme';
    b.innerHTML = '<span aria-hidden="true" class="bouton-theme-ic"></span>Mode jour';
    var maj = function () {
      var jour = d.getAttribute('data-theme') === 'jour';
      b.setAttribute('aria-pressed', String(jour));
      b.title = jour ? 'Revenir au mode nuit' : 'Passer au mode jour';
    };
    b.addEventListener('click', function () {
      var t = d.getAttribute('data-theme') === 'jour' ? 'nuit' : 'jour';
      appliquer(t);
      try { localStorage.setItem(CLE, t); } catch (e) { /* ignoré */ }
      var u = new URL(location.href);
      if (t === 'jour') u.searchParams.set('theme', 'jour'); else u.searchParams.delete('theme');
      try { history.replaceState(null, '', u.toString()); } catch (e) { /* file:// selon navigateur */ }
      propager(t); maj();
    });
    hote.appendChild(b);
    maj();
    if (theme === 'jour' || presentation) propager(theme);
  });
})();
