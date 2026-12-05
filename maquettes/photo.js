/* auto-biz · maquettes v0 · photos réelles de véhicules (BK-012).
   photoV(nom, alt, options) rend <span class="photo-v"><img …></span> pointant vers maquettes/photos/<nom>.webp.
   Aucune autre source que le dossier maquettes/photos/. Chargé en tête de page. */
(function () {
  var script = document.currentScript;
  var BASE = new URL('photos/', script.src).href;
  window.photoV = function (nom, alt, o) {
    o = o || {};
    var style = (o.ratio ? '--ratio:' + o.ratio + ';' : '') + (o.cadrage ? '--cadrage:' + o.cadrage + ';' : '');
    return '<span class="photo-v ' + (o.classe || '') + '"' + (style ? ' style="' + style + '"' : '') + '>' +
      '<img src="' + BASE + nom + '.webp" alt="' + (alt || '').replace(/"/g, '&quot;') + '"' +
      (o.lazy === false ? ' fetchpriority="high"' : ' loading="lazy"') + ' decoding="async" width="800" height="600"></span>';
  };
  // Le crédit photo ne s'affiche que si au moins une photo réelle s'est chargée
  document.addEventListener('load', function (e) {
    var t = e.target;
    if (t && t.tagName === 'IMG' && t.closest && t.closest('.photo-v')) document.documentElement.classList.add('photos-presentes');
  }, true);
  // Fichier absent (photos pas encore livrées) : silhouette neutre plutôt qu'une image cassée
  document.addEventListener('error', function (e) {
    var t = e.target;
    if (t && t.tagName === 'IMG' && t.closest && t.closest('.photo-v')) t.closest('.photo-v').classList.add('manquante');
  }, true);
})();
