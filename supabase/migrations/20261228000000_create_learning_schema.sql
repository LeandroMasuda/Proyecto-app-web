create table public.decks (
  id uuid primary key default gen_random_uuid(),
  name text not null
);

create table public.cards (
  id uuid primary key default gen_random_uuid(),
  deck_id uuid not null references public.decks(id) on delete cascade,
  term text not null,
  meaning_es text not null,
  meaning_en text not null,
  example_en text not null,
  example_es text not null
);

create table public.progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  card_id uuid not null references public.cards(id) on delete cascade,
  interval_days integer not null default 0 check (interval_days >= 0),
  next_review timestamptz not null default now(),
  constraint progress_user_card_unique primary key (user_id, card_id)
);

create index progress_user_next_review_idx
  on public.progress (user_id, next_review);

alter table public.decks enable row level security;
alter table public.cards enable row level security;
alter table public.progress enable row level security;

grant usage on schema public to authenticated;
grant select on table public.decks, public.cards to authenticated;
grant select, insert, update, delete on table public.progress to authenticated;

create policy "Authenticated users can read decks"
  on public.decks
  for select
  to authenticated
  using (true);

create policy "Authenticated users can read cards"
  on public.cards
  for select
  to authenticated
  using (true);

create policy "Users can read their own progress"
  on public.progress
  for select
  to authenticated
  using (auth.uid() = user_id);

create policy "Users can insert their own progress"
  on public.progress
  for insert
  to authenticated
  with check (auth.uid() = user_id);

create policy "Users can update their own progress"
  on public.progress
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Users can delete their own progress"
  on public.progress
  for delete
  to authenticated
  using (auth.uid() = user_id);

insert into public.decks (id, name)
values ('00000000-0000-4000-8000-000000000001', 'Git y control de versiones')
on conflict (id) do update set name = excluded.name;

insert into public.cards (
  id, deck_id, term, meaning_es, meaning_en, example_en, example_es
)
values
  (
    '10000000-0000-4000-8000-000000000001',
    '00000000-0000-4000-8000-000000000001',
    'repository',
    'Repositorio: espacio donde se almacenan y organizan los archivos de un proyecto.',
    'A storage location for a project and its version history.',
    'The team stores the source code in a shared repository.',
    'El equipo guarda el código fuente en un repositorio compartido.'
  ),
  (
    '10000000-0000-4000-8000-000000000002',
    '00000000-0000-4000-8000-000000000001',
    'commit',
    'Confirmación: conjunto de cambios guardado en el historial del repositorio.',
    'A saved snapshot of changes in a repository.',
    'Create a commit after you finish fixing the bug.',
    'Creá una confirmación después de terminar de corregir el error.'
  ),
  (
    '10000000-0000-4000-8000-000000000003',
    '00000000-0000-4000-8000-000000000001',
    'branch',
    'Rama: línea independiente de desarrollo dentro de un repositorio.',
    'An independent line of development in a repository.',
    'She created a branch to work on the new feature.',
    'Ella creó una rama para trabajar en la nueva funcionalidad.'
  ),
  (
    '10000000-0000-4000-8000-000000000004',
    '00000000-0000-4000-8000-000000000001',
    'merge',
    'Fusionar: integrar cambios de una rama en otra.',
    'To combine changes from one branch into another.',
    'We will merge the feature branch into main.',
    'Vamos a integrar la rama de la funcionalidad en main.'
  ),
  (
    '10000000-0000-4000-8000-000000000005',
    '00000000-0000-4000-8000-000000000001',
    'merge conflict',
    'Conflicto de fusión: cambios incompatibles que requieren resolución manual.',
    'A situation where Git cannot automatically combine changes.',
    'Git reported a merge conflict in the configuration file.',
    'Git informó un conflicto de fusión en el archivo de configuración.'
  ),
  (
    '10000000-0000-4000-8000-000000000006',
    '00000000-0000-4000-8000-000000000001',
    'pull request',
    'Solicitud de integración: propuesta para revisar e incorporar cambios.',
    'A proposal to review and merge changes into a project.',
    'I opened a pull request so the team can review my changes.',
    'Abrí una solicitud de integración para que el equipo revise mis cambios.'
  ),
  (
    '10000000-0000-4000-8000-000000000007',
    '00000000-0000-4000-8000-000000000001',
    'clone',
    'Clonar: crear una copia local de un repositorio remoto.',
    'To create a local copy of a remote repository.',
    'Clone the repository before you start contributing.',
    'Cloná el repositorio antes de empezar a colaborar.'
  ),
  (
    '10000000-0000-4000-8000-000000000008',
    '00000000-0000-4000-8000-000000000001',
    'staging area',
    'Área de preparación: zona donde se seleccionan cambios para el próximo commit.',
    'The place where changes are selected for the next commit.',
    'Add the updated files to the staging area.',
    'Agregá los archivos actualizados al área de preparación.'
  ),
  (
    '10000000-0000-4000-8000-000000000009',
    '00000000-0000-4000-8000-000000000001',
    'remote',
    'Remoto: repositorio alojado en otro servidor y conectado al repositorio local.',
    'A version of a repository hosted on another server.',
    'Push your commits to the remote repository.',
    'Enviá tus confirmaciones al repositorio remoto.'
  ),
  (
    '10000000-0000-4000-8000-000000000010',
    '00000000-0000-4000-8000-000000000001',
    'working tree',
    'Árbol de trabajo: archivos del proyecto en los que estás trabajando localmente.',
    'The files and directories currently checked out in your working directory.',
    'Check the working tree for uncommitted changes.',
    'Revisá el árbol de trabajo para encontrar cambios sin confirmar.'
  )
on conflict (id) do update set
  deck_id = excluded.deck_id,
  term = excluded.term,
  meaning_es = excluded.meaning_es,
  meaning_en = excluded.meaning_en,
  example_en = excluded.example_en,
  example_es = excluded.example_es;
