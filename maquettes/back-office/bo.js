/* auto-biz · maquettes v0 · socle commun des écrans du back-office : menu, onglets, révélations.
   Le module courant est lu dans <body data-module="...">. Aucune ressource externe. */
(function () {
  var ic = {
    accueil: '<path d="M3 11l9-7 9 7v9a1 1 0 0 1-1 1h-5v-6H9v6H4a1 1 0 0 1-1-1z"/>',
    parc: '<path d="M3 15l2-6h14l2 6v4H3z"/><circle cx="7.5" cy="16.5" r="1.5"/><circle cx="16.5" cy="16.5" r="1.5"/>',
    ventes: '<path d="M4 7h16l-2 11H6z"/><path d="M9 7V5a3 3 0 0 1 6 0v2"/>',
    loc: '<rect x="3" y="5" width="18" height="16" rx="2"/><path d="M3 10h18M8 3v4M16 3v4"/>',
    imp: '<path d="M3 17l2 3h14l2-3"/><path d="M5 17V9h14v8"/><path d="M12 9V3"/>',
    clients: '<circle cx="9" cy="8" r="3.5"/><path d="M2.5 20c.8-4 3.5-6 6.5-6s5.7 2 6.5 6"/><path d="M16 4.5a3.5 3.5 0 0 1 0 7M18 14c2 .8 3.2 2.8 3.5 6"/>',
    prosp: '<circle cx="12" cy="12" r="8"/><circle cx="12" cy="12" r="4"/><circle cx="12" cy="12" r=".8"/>',
    sav: '<path d="M14.5 5.5a4 4 0 0 0 5 5L12 18l-3 3-3-3 3-3 7.5-7.5"/>',
    fin: '<path d="M3 7h18v12H3z"/><path d="M3 11h18"/><circle cx="16" cy="15" r="1.2"/>',
    docs: '<path d="M6 3h8l5 5v13H6z"/><path d="M14 3v5h5"/>',
    pers: '<circle cx="12" cy="8" r="4"/><path d="M4 21c1-5 4.5-7 8-7s7 2 8 7"/>',
    rap: '<path d="M4 20V10M10 20V4M16 20v-7M22 20H2"/>'
  };
  // [libellé, icône, pastille, fichier]
  var entrees = [
    ['Tableau de bord', 'accueil', 0, 'tableau-de-bord.html'], ['—', 'Exploitation'],
    ['Parc', 'parc', 0, 'parc.html'], ['Ventes', 'ventes', 3, 'ventes.html'], ['Locations', 'loc', 1, 'locations.html'],
    ['Importations', 'imp'], ['Clients', 'clients', 0, 'clients.html'], ['Prospection', 'prosp'], ['SAV', 'sav', 2],
    ['—', 'Gestion'], ['Finances', 'fin', 1, 'finances.html'], ['Documents', 'docs'], ['Personnel', 'pers', 0, 'personnel.html'], ['Rapports', 'rap']
  ];
  var courant = document.body.getAttribute('data-module');
  var ul = document.getElementById('menu');
  if (ul) {
    ul.innerHTML = entrees.map(function (e) {
      if (e[0] === '—') return '<li class="titre-groupe" aria-hidden="true">' + e[1] + '</li>';
      var cur = e[3] && e[3] === courant;
      return '<li><a href="' + (e[3] || '#') + '"' + (cur ? ' aria-current="page"' : '') + '><svg viewBox="0 0 24 24" aria-hidden="true">' + ic[e[1]] + '</svg>' + e[0] +
        (e[2] ? '<span class="nb" aria-label="' + e[2] + ' en attente">' + e[2] + '</span>' : '') + '</a></li>';
    }).join('');
  }

  // Onglets et segments : un seul bouton pressé par groupe
  document.querySelectorAll('.onglets, .segment').forEach(function (g) {
    g.addEventListener('click', function (ev) {
      var b = ev.target.closest('button'); if (!b) return;
      g.querySelectorAll('button').forEach(function (x) { x.setAttribute('aria-pressed', String(x === b)); });
    });
  });

  // Révélations au défilement (désactivées si mouvement réduit)
  var reduit = matchMedia('(prefers-reduced-motion: reduce)').matches;
  window.reveler = function () {
    var els = document.querySelectorAll('.revele:not(.vu)');
    if ('IntersectionObserver' in window && !reduit) {
      var obs = new IntersectionObserver(function (es) { es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('vu'); obs.unobserve(e.target); } }); }, { threshold: .1 });
      els.forEach(function (el) { obs.observe(el); });
    } else els.forEach(function (el) { el.classList.add('vu'); });
  };
  window.fcfa = function (n) { return new Intl.NumberFormat('fr-FR').format(Math.round(n)) + ' FCFA'; };
  window.millions = function (n) { return new Intl.NumberFormat('fr-FR', { maximumFractionDigits: 1 }).format(n / 1e6) + ' M'; };
})();
