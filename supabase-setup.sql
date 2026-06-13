-- Supabase setup voor Hansie Pansie
-- Ga naar Supabase > SQL Editor > New query, plak alles en klik Run.

create table if not exists hp_content (
  section text primary key,
  data jsonb not null,
  updated_at timestamptz default now()
);

alter table hp_content enable row level security;

drop policy if exists "read all" on hp_content;
drop policy if exists "insert all" on hp_content;
drop policy if exists "update all" on hp_content;

create policy "read all" on hp_content for select using (true);
create policy "insert all" on hp_content for insert with check (true);
create policy "update all" on hp_content for update using (true) with check (true);

insert into hp_content(section, data) values
('home','{"titel":"Hansie Pansie","ondertitel":"Dom, maar blij.","tekst":"Welkom op de officiële Hansie Pansie-site: strips, flauwe moppen, nieuws, archief, kalender, Hall of Fame, personages en de volledige Hansie Pansie-wereld.","cover":"cover-hansie.png","knop1":"Lees strips","knop2":"Top 10 moppen"}'),
('populair','{"datum":"Deze maand","titel":"De Grote Pauzeknop","tekst":"De populairste strip van deze maand. Hansie bewijst dat niets doen ook hard werken kan zijn.","img":"cover-hansie.png","link":"strips.html"}'),
('strips','[{"datum":"#1","titel":"De Grote Pauzeknop","tekst":"Hansie noemt niets doen een talent.","img":"cover-hansie.png"},{"datum":"#2","titel":"Het Lege Huiswerk","tekst":"Een excuus dat bijna slim klinkt.","img":""},{"datum":"#3","titel":"Opa Hansie","tekst":"Opa Hansie geeft raad waar niemand om vroeg.","img":""},{"datum":"#4","titel":"De Vergeten Bril","tekst":"Hansie ziet het probleem pas als hij het vergeet.","img":""}]'),
('moppen','["Ik ben niet lui. Ik sta op energiebesparing.","Waarom is een wiskundeboek somber? Omdat het vol problemen staat.","Mijn huiswerk is op vakantie.","Ik kom niet te laat, de les begint te vroeg.","Mijn kamer is opgeruimd: alles ligt onder mijn bed.","Waarom praat de computer zacht? Stille modus.","Nul punten? Mooi rond getal.","Mijn agenda zit vol, dus ik deed hem dicht.","Ik heb niet gespiekt. Mijn ogen gingen wandelen.","Sporten is gezond, daarom kijk ik ernaar."]'),
('nieuws','[{"datum":"Juni 2026","titel":"Nieuwe website","tekst":"De Hansie Pansie-site is volledig vernieuwd.","img":"cover-hansie.png"},{"datum":"Binnenkort","titel":"Nieuwe strips","tekst":"Er komen nieuwe verhalen aan.","img":""},{"datum":"Maandelijks","titel":"Nieuwe Top 10","tekst":"De moppenlijst wordt aangepast.","img":""}]'),
('archief','[{"datum":"2026","titel":"Hansie Pansie 1","tekst":"Het eerste grappenboek.","img":"cover-hansie.png"},{"datum":"2026","titel":"De Grote Pauzeknop","tekst":"Een klassieker over niets doen.","img":""},{"datum":"2026","titel":"Opa Hansie","tekst":"Opa Hansie verschijnt voor het eerst.","img":""}]'),
('kalender','[{"datum":"1 juli","titel":"Nieuwe Top 10","tekst":"De moppenlijst krijgt een update.","img":""},{"datum":"15 juli","titel":"Nieuwe strip","tekst":"Een nieuwe strip komt online.","img":""},{"datum":"1 augustus","titel":"Hall of Fame update","tekst":"Nieuwe favorieten worden gekozen.","img":""}]'),
('hall','[{"datum":"#1","titel":"De Grote Pauzeknop","tekst":"Populairste strip.","img":"cover-hansie.png"},{"datum":"#2","titel":"Het Lege Huiswerk","tekst":"Beste schoolgrap.","img":""},{"datum":"#3","titel":"Opa Hansie","tekst":"Beste personage.","img":""}]'),
('wereld','[{"datum":"School","titel":"De klas","tekst":"Hier ontstaan de meeste domme ideeën.","img":""},{"datum":"Thuis","titel":"Huis van Hansie","tekst":"De plek voor flauwe moppen.","img":""},{"datum":"Frituur","titel":"De frituur","tekst":"Hansie denkt hier het best na.","img":""},{"datum":"Winkel","titel":"De winkel","tekst":"Waar acties soms extra duur zijn.","img":""}]'),
('personages','[{"datum":"Hoofdfiguur","titel":"Hansie Pansie","tekst":"Een tiener met domme ideeën.","img":""},{"datum":"Familie","titel":"Opa Hansie","tekst":"Doet alsof hij wijs is.","img":""},{"datum":"Iedereen","titel":"Andere Hansies","tekst":"Iedereen kan in een Hansie Pansie-costuum zitten.","img":""}]'),
('makers','[{"datum":"Maker","titel":"Alistair","tekst":"Concept, website en stijl.","img":""},{"datum":"Maker","titel":"Jeff","tekst":"Moppen, verhalen en ideeën.","img":""},{"datum":"Maker","titel":"Maurice","tekst":"Personages en presentatie.","img":""}]')
on conflict(section) do nothing;
