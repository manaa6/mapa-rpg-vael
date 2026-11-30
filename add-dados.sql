-- Rode uma vez no SQL Editor do Supabase (pode repetir sem erro).
create table if not exists rolls (
  id bigint generated always as identity primary key,
  user_id uuid references auth.users on delete cascade,
  nome text, label text, expr text, total int, detalhe text,
  secret boolean not null default false,
  created_at timestamptz default now()
);
alter table rolls enable row level security;
drop policy if exists rolls_sel on rolls;
drop policy if exists rolls_ins on rolls;
drop policy if exists rolls_del on rolls;
create policy rolls_sel on rolls for select using (not secret or is_dm() or user_id = auth.uid());
create policy rolls_ins on rolls for insert with check (user_id = auth.uid() and (not secret or is_dm()));
create policy rolls_del on rolls for delete using (is_dm());
grant select, insert, delete on public.rolls to authenticated;
notify pgrst, 'reload schema';
-- Para limpar o histórico de dados (opcional): delete from rolls;
