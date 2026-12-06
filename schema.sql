-- Run in the Supabase SQL editor.
create table profiles (
  id uuid primary key references auth.users on delete cascade,
  name text, level text default 'Beginner', language text default 'English',
  goal text, subjects text[] default '{}'
);
create table mastery (
  user_id uuid references auth.users on delete cascade,
  topic text, subject text, score int default 30, attempts int default 0, correct int default 0,
  updated_at timestamptz default now(),
  primary key (user_id, topic)
);
create table chat_messages (
  id bigint generated always as identity primary key,
  user_id uuid references auth.users on delete cascade,
  role text check (role in ('user','assistant')), content text,
  created_at timestamptz default now()
);
alter table profiles enable row level security;
alter table mastery enable row level security;
alter table chat_messages enable row level security;
create policy "own profile" on profiles for all using (auth.uid() = id) with check (auth.uid() = id);
create policy "own mastery" on mastery for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own chat" on chat_messages for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
