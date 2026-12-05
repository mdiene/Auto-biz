/* auto-biz · maquettes v0 · bascule mode nuit / mode jour.
   Nuit par défaut. ?theme=jour (ou nuit) dans l'URL l'emporte ; sinon le choix mémorisé par le bouton.
   Chargé en tête de page pour éviter le flash ; aucune ressource externe. */
(function () {
  var CLE = 'autobiz-theme';
  var d = document.documentElement;
  var parametre = new URLSearchParams(location.search).get('theme');
  var memoire = null;
  try { memoire = localStorage.getItem(CLE); } catch (e) { /* stockage indisponible (file://, mode privé) */ }
  var theme = (parametre === 'jour' || parametre === 'nuit') ? parametre : (memoire === 'jour' ? 'jour' : 'nuit');

  var appliquer = function (t) {
    if (t === 'jour') d.setAttribute('data-theme', 'jour'); else d.removeAttribute('data-theme');
  };
  appliquer(theme);
  var morceaux = location.pathname.split('/').filter(Boolean).slice(-2);
  d.setAttribute('data-page', morceaux.join('-').replace(/\.html$/, ''));

  // Propage ?theme=jour aux liens internes vers d'autres maquettes
  var propager = function (t) {
    document.querySelectorAll('a[href$=".html"], a[href*=".html#"]').forEach(function (a) {
      var h = a.getAttribute('href');
      if (/^[a-z]+:/i.test(h)) return;
      var base = h.split('#')[0].split('?')[0], ancre = h.indexOf('#') >= 0 ? h.slice(h.indexOf('#')) : '';
      a.setAttribute('href', base + (t === 'jour' ? '?theme=jour' : '') + ancre);
    });
  };

  document.addEventListener('DOMContentLoaded', function () {
    var hote = document.querySelector('.bandeau-maquette');
    if (!hote) return;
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
    if (theme === 'jour') propager('jour');
  });
})();
