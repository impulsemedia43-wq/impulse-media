-- =====================================================================
-- IMPULSE MEDIA — vencimento combinado e mês não cobrado
-- Guarda, por cliente e por mês, uma data de vencimento diferente
-- (cliente combinou pagar outro dia) ou que aquele mês não vai ser cobrado.
-- Rode uma vez: SQL Editor > New query > cole tudo > Run
-- =====================================================================
create table if not exists due_dates (
  id          bigint generated always as identity primary key,
  owner       uuid not null default auth.uid() references auth.users(id) on delete cascade,
  client_id   bigint not null references clients(id) on delete cascade,
  ref_mes     date not null,                    -- mês da mensalidade (dia 1)
  dia         date,                             -- novo vencimento desse mês
  isento      boolean not null default false,   -- não cobrar esse mês
  unique (client_id, ref_mes)
);
alter table due_dates enable row level security;
drop policy if exists "dono" on due_dates;
create policy "dono" on due_dates for all using (owner = auth.uid()) with check (owner = auth.uid());
