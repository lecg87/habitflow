-- ============================================================
-- HabitFlow – Ejecuta este SQL en Supabase > SQL Editor
-- ============================================================

-- HÁBITOS
create table habits (
  id          uuid default gen_random_uuid() primary key,
  user_id     uuid references auth.users not null,
  name        text not null,
  cat         text not null default 'salud',
  freq        text not null default 'diario',
  goal        integer not null default 30,
  icon        text default '🎯',
  notes       text default '',
  created     date default current_date,
  created_at  timestamptz default now()
);
alter table habits enable row level security;
create policy "Usuarios solo ven sus hábitos" on habits
  for all using (auth.uid() = user_id);

-- COMPLETADOS
create table completions (
  id          uuid default gen_random_uuid() primary key,
  user_id     uuid references auth.users not null,
  habit_id    uuid references habits on delete cascade not null,
  date        date not null,
  unique (user_id, habit_id, date)
);
alter table completions enable row level security;
create policy "Usuarios solo ven sus completados" on completions
  for all using (auth.uid() = user_id);

-- TRANSACCIONES
create table transactions (
  id          uuid default gen_random_uuid() primary key,
  user_id     uuid references auth.users not null,
  type        text not null check (type in ('income', 'expense')),
  description text not null,
  amount      numeric(12,2) not null,
  cat         text not null default 'Otros',
  date        date not null,
  created_at  timestamptz default now()
);
alter table transactions enable row level security;
create policy "Usuarios solo ven sus transacciones" on transactions
  for all using (auth.uid() = user_id);

-- METAS DE AHORRO
create table savings (
  id          uuid default gen_random_uuid() primary key,
  user_id     uuid references auth.users not null,
  name        text not null,
  icon        text default '💰',
  target      numeric(12,2) not null,
  current     numeric(12,2) default 0,
  target_date date,
  created_at  timestamptz default now()
);
alter table savings enable row level security;
create policy "Usuarios solo ven sus ahorros" on savings
  for all using (auth.uid() = user_id);
