-- Essai : migration aller (socle multi-concession, véhicules, locations). Format compatible Supabase.
create schema app;
grant usage on schema app to authenticated, service_role;

create table app.concessions (
  id uuid primary key default gen_random_uuid(),
  nom text not null,
  created_at timestamptz not null default now()
);

create table app.membres (
  concession_id uuid not null references app.concessions(id),
  user_id uuid not null,
  role text not null check (role in ('patron','secretaire','commercial','resp_location','resp_import','resp_sav','comptable','chauffeur')),
  primary key (concession_id, user_id)
);

-- Concession courante : claim du JWT (Supabase) ; vérifiée contre l'appartenance.
create function app.concession_courante() returns uuid language sql stable security definer set search_path = '' as $$
  select m.concession_id from app.membres m
  where m.user_id = auth.uid()
    and m.concession_id = nullif(auth.jwt()->>'concession_id','')::uuid
$$;
revoke all on function app.concession_courante() from public;
grant execute on function app.concession_courante() to authenticated;

create table app.vehicules (
  id uuid primary key default gen_random_uuid(),
  concession_id uuid not null references app.concessions(id),
  marque text not null, modele text not null, annee int,
  vin text,
  statut text not null default 'en_preparation'
    check (statut in ('en_preparation','disponible','reserve','en_vente','en_location','en_maintenance','vendu','retire')),
  prix_vente_fcfa bigint check (prix_vente_fcfa >= 0),
  created_at timestamptz not null default now()
);
create unique index vehicules_vin_unique on app.vehicules (concession_id, vin) where vin is not null;
-- Clé candidate pour les clés étrangères composées : interdit tout lien entre deux concessions.
alter table app.vehicules add constraint vehicules_concession_id_unique unique (concession_id, id);

create table app.locations (
  id uuid primary key default gen_random_uuid(),
  concession_id uuid not null references app.concessions(id),
  vehicule_id uuid not null,
  periode tstzrange not null check (not isempty(periode)),
  statut text not null default 'reservee' check (statut in ('reservee','en_cours','terminee','annulee')),
  montant_fcfa bigint not null check (montant_fcfa >= 0),
  caution_fcfa bigint not null default 0 check (caution_fcfa >= 0),
  foreign key (concession_id, vehicule_id) references app.vehicules (concession_id, id),
  exclude using gist (vehicule_id with =, periode with &&) where (statut <> 'annulee')
);

-- Un véhicule vendu, retiré ou en maintenance n'est pas réservable (R-11).
-- security definer : le contrôle ne doit pas dépendre de ce que la RLS laisse voir.
create function app.verifier_vehicule_louable() returns trigger language plpgsql
  security definer set search_path = '' as $$
begin
  if exists (select 1 from app.vehicules v where v.id = new.vehicule_id
             and v.statut in ('vendu','retire','en_maintenance')) then
    raise exception 'vehicule non louable' using errcode = 'P0001';
  end if;
  return new;
end $$;
create trigger locations_vehicule_louable before insert or update on app.locations
  for each row execute function app.verifier_vehicule_louable();

-- RLS (R-01)
alter table app.concessions enable row level security;
alter table app.membres     enable row level security;
alter table app.vehicules   enable row level security;
alter table app.locations   enable row level security;

create policy concessions_isolation on app.concessions for select to authenticated
  using (id = (select app.concession_courante()));
create policy membres_isolation on app.membres for select to authenticated
  using (concession_id = (select app.concession_courante()));
create policy vehicules_isolation on app.vehicules for all to authenticated
  using (concession_id = (select app.concession_courante()))
  with check (concession_id = (select app.concession_courante()));
create policy locations_isolation on app.locations for all to authenticated
  using (concession_id = (select app.concession_courante()))
  with check (concession_id = (select app.concession_courante()));

grant select on app.concessions, app.membres to authenticated;
grant select, insert, update on app.vehicules, app.locations to authenticated;
grant all on all tables in schema app to service_role;
