-- Essai EP-03 (étanchéité) et EP-04 (exclusion), plus R-10 et R-11. Arrêt à la première erreur.
\set ON_ERROR_STOP on
begin;
-- Données (en super-utilisateur, comme une migration de démonstration)
insert into app.concessions (id, nom) values
  ('11111111-1111-1111-1111-111111111111','Concession A'),
  ('22222222-2222-2222-2222-222222222222','Concession B');
insert into app.membres values
  ('11111111-1111-1111-1111-111111111111','aaaaaaaa-0000-0000-0000-000000000001','patron'),
  ('22222222-2222-2222-2222-222222222222','bbbbbbbb-0000-0000-0000-000000000001','patron');
insert into app.vehicules (id, concession_id, marque, modele, vin, statut, prix_vente_fcfa) values
  ('a0000000-0000-0000-0000-00000000000a','11111111-1111-1111-1111-111111111111','Toyota','Prado','VIN-A-1','disponible',32500000),
  ('a0000000-0000-0000-0000-00000000000b','11111111-1111-1111-1111-111111111111','Kia','K5','VIN-A-2','en_maintenance',15800000),
  ('b0000000-0000-0000-0000-00000000000a','22222222-2222-2222-2222-222222222222','Hyundai','Tucson','VIN-A-1','disponible',18900000);
-- R-10 : même VIN accepté dans une autre concession (ci-dessus), refusé dans la même :
do $$ begin
  begin
    insert into app.vehicules (concession_id, marque, modele, vin) values ('11111111-1111-1111-1111-111111111111','X','Y','VIN-A-1');
    raise exception 'ECHEC R-10 : VIN en double accepté' using errcode = 'ZZ001';
  exception when unique_violation then raise notice 'OK R-10 : VIN unique par concession';
  end;
end $$;

-- Utilisateur de la concession A
set local role authenticated;
select set_config('request.jwt.claims', '{"sub":"aaaaaaaa-0000-0000-0000-000000000001","concession_id":"11111111-1111-1111-1111-111111111111"}', true);
do $$ declare n int; begin
  select count(*) into n from app.vehicules;
  if n <> 2 then raise exception 'ECHEC EP-03 : A voit % véhicules au lieu de 2', n using errcode = 'ZZ001'; end if;
  select count(*) into n from app.vehicules where concession_id = '22222222-2222-2222-2222-222222222222';
  if n <> 0 then raise exception 'ECHEC EP-03 : A voit des véhicules de B' using errcode = 'ZZ001'; end if;
  raise notice 'OK EP-03 : A ne voit que ses 2 véhicules';
end $$;
-- A ne peut pas écrire chez B
do $$ begin
  begin
    insert into app.vehicules (concession_id, marque, modele) values ('22222222-2222-2222-2222-222222222222','Intrus','Z');
    raise exception 'ECHEC EP-03 : A a écrit chez B' using errcode = 'ZZ001';
  exception when insufficient_privilege then raise notice 'OK EP-03 : écriture chez B refusée (RLS)';
  end;
end $$;
-- A ne peut pas usurper la concession B par le claim
select set_config('request.jwt.claims', '{"sub":"aaaaaaaa-0000-0000-0000-000000000001","concession_id":"22222222-2222-2222-2222-222222222222"}', true);
do $$ declare n int; begin
  select count(*) into n from app.vehicules;
  if n <> 0 then raise exception 'ECHEC EP-03 : claim usurpé, % lignes visibles', n using errcode = 'ZZ001'; end if;
  raise notice 'OK EP-03 : claim de concession non membre = 0 ligne';
end $$;
select set_config('request.jwt.claims', '{"sub":"aaaaaaaa-0000-0000-0000-000000000001","concession_id":"11111111-1111-1111-1111-111111111111"}', true);

-- EP-04 : non-chevauchement
insert into app.locations (concession_id, vehicule_id, periode, montant_fcfa, caution_fcfa) values
  ('11111111-1111-1111-1111-111111111111','a0000000-0000-0000-0000-00000000000a', tstzrange('2027-01-10 09:00+00','2027-01-13 09:00+00'), 165000, 300000);
do $$ begin
  begin
    insert into app.locations (concession_id, vehicule_id, periode, montant_fcfa) values
      ('11111111-1111-1111-1111-111111111111','a0000000-0000-0000-0000-00000000000a', tstzrange('2027-01-12 09:00+00','2027-01-15 09:00+00'), 165000);
    raise exception 'ECHEC EP-04 : chevauchement accepté' using errcode = 'ZZ001';
  exception when exclusion_violation then raise notice 'OK EP-04 : chevauchement refusé par la contrainte';
  end;
end $$;
-- Location contiguë acceptée (bornes [) )
insert into app.locations (concession_id, vehicule_id, periode, montant_fcfa) values
  ('11111111-1111-1111-1111-111111111111','a0000000-0000-0000-0000-00000000000a', tstzrange('2027-01-13 09:00+00','2027-01-14 09:00+00'), 55000);
-- Une réservation annulée libère le créneau
update app.locations set statut = 'annulee' where montant_fcfa = 55000;
insert into app.locations (concession_id, vehicule_id, periode, montant_fcfa) values
  ('11111111-1111-1111-1111-111111111111','a0000000-0000-0000-0000-00000000000a', tstzrange('2027-01-13 09:00+00','2027-01-14 09:00+00'), 55000);
do $$ begin raise notice 'OK EP-04 : contigu accepté, créneau annulé réutilisable'; end $$;
-- R-11 : véhicule en maintenance non louable
do $$ begin
  begin
    insert into app.locations (concession_id, vehicule_id, periode, montant_fcfa) values
      ('11111111-1111-1111-1111-111111111111','a0000000-0000-0000-0000-00000000000b', tstzrange('2027-02-01 09:00+00','2027-02-02 09:00+00'), 55000);
    raise exception 'ECHEC R-11 : véhicule en maintenance loué' using errcode = 'ZZ001';
  exception when sqlstate 'P0001' then raise notice 'OK R-11 : véhicule en maintenance refusé';
  end;
end $$;
-- A ne peut pas louer un véhicule de B (même en connaissant son id)
do $$ begin
  begin
    insert into app.locations (concession_id, vehicule_id, periode, montant_fcfa) values
      ('11111111-1111-1111-1111-111111111111','b0000000-0000-0000-0000-00000000000a', tstzrange('2027-03-01 09:00+00','2027-03-02 09:00+00'), 55000);
    raise exception 'ECHEC : A a loué un véhicule de B' using errcode = 'ZZ001';
  exception when foreign_key_violation then raise notice 'OK EP-03 : location d''un véhicule d''une autre concession refusée (clé étrangère composée)';
  end;
end $$;
rollback;
