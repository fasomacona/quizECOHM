-- Ejecuta esto en el SQL Editor de Supabase (https://supabase.com/dashboard)

-- Salas / sesiones del quiz
create table if not exists quiz_rooms (
  code text primary key,
  title text default 'Quiz CONAMAT',
  active boolean default true,
  created_at timestamptz default now()
);

-- Alumnos registrados en una sala
create table if not exists quiz_players (
  id uuid primary key default gen_random_uuid(),
  room_code text references quiz_rooms(code) on delete cascade,
  name text not null,
  group_name text default '',
  score int default 0,
  correct int default 0,
  incorrect int default 0,
  answered int default 0,
  finished boolean default false,
  joined_at timestamptz default now()
);

-- Cada respuesta por pregunta
create table if not exists quiz_answers (
  id uuid primary key default gen_random_uuid(),
  room_code text not null,
  player_id uuid references quiz_players(id) on delete cascade,
  question_index int not null,
  is_correct boolean not null,
  time_ms int default 0,
  answered_at timestamptz default now(),
  unique(player_id, question_index)
);

-- Índices para el panel en vivo
create index if not exists idx_players_room on quiz_players(room_code);
create index if not exists idx_answers_room on quiz_answers(room_code);
create index if not exists idx_answers_q on quiz_answers(room_code, question_index);

-- Políticas abiertas para anon (uso escolar; en producción restringe)
alter table quiz_rooms enable row level security;
alter table quiz_players enable row level security;
alter table quiz_answers enable row level security;

drop policy if exists "rooms_all" on quiz_rooms;
create policy "rooms_all" on quiz_rooms for all using (true) with check (true);

drop policy if exists "players_all" on quiz_players;
create policy "players_all" on quiz_players for all using (true) with check (true);

drop policy if exists "answers_all" on quiz_answers;
create policy "answers_all" on quiz_answers for all using (true) with check (true);
