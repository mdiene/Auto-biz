---
paths:
  - "apps/mobile/**"
---

# Règles : application mobile

- Mêmes règles d'autorisation que le web : le serveur (RLS + API) fait foi.
- Mode hors ligne pour l'état des lieux et les missions chauffeur : file locale, synchronisation idempotente, conflit signalé et jamais écrasé en silence.
- Photos compressées avant envoi ; stockage privé, URL signées.
- Session protégée (biométrie ou code), déconnexion possible à tout moment, jeton révocable.
- Aucun secret dans le paquet de l'application.
- Cibles tactiles ≥ 44 px, police dynamique, lecteur d'écran testé (VoiceOver, TalkBack).
