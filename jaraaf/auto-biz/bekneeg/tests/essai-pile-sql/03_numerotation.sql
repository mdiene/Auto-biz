-- Essai EP-07 (partie base) : numérotation séquentielle sans trou par concession et par type (R-17).
create table app.compteurs (
  concession_id uuid not null references app.concessions(id),
  type_doc text not null check (type_doc in ('DEV','FAC','AV','REC','CTR')),
  annee int not null,
  dernier bigint not null default 0,
  primary key (concession_id, type_doc, annee)
);
create table app.factures (
  id uuid primary key default gen_random_uuid(),
  concession_id uuid not null references app.concessions(id),
  numero text not null,
  montant_fcfa bigint not null,
  unique (concession_id, numero)
);
create function app.prochain_numero(p_concession uuid, p_type text) returns text
language plpgsql security definer set search_path = '' as $$
declare v_annee int := extract(year from now() at time zone 'Africa/Dakar'); v_n bigint;
begin
  insert into app.compteurs (concession_id, type_doc, annee) values (p_concession, p_type, v_annee)
    on conflict do nothing;
  update app.compteurs set dernier = dernier + 1
    where concession_id = p_concession and type_doc = p_type and annee = v_annee
    returning dernier into v_n;           -- verrou de ligne : les transactions concurrentes attendent
  return p_type || '-' || v_annee || '-' || lpad(v_n::text, 5, '0');
end $$;
insert into app.concessions (id, nom) values ('11111111-1111-1111-1111-111111111111','Concession A') on conflict do nothing;
