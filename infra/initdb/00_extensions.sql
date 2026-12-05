-- Extensions nécessaires dès l'essai de pile (EP-01, EP-04).
-- btree_gist : contrainte d'exclusion sur (vehicule_id, période) pour interdire les chevauchements de location.
create extension if not exists pgcrypto;
create extension if not exists btree_gist;
create extension if not exists citext;
