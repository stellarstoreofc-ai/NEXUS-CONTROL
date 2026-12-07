-- Tabela do SITE DE TESTE (branch "teste" na Vercel). Rode uma vez no
-- Supabase → SQL Editor. O site de teste grava só aqui; o site real continua
-- usando financeiro_dados. Na primeira entrada no teste, o app copia a sua
-- linha do real para cá.

create table if not exists financeiro_dados_teste (
  user_id uuid primary key references auth.users(id) on delete cascade,
  contas jsonb not null default '[]'::jsonb,
  faturamento jsonb not null default '{}'::jsonb,
  lembretes jsonb not null default '[]'::jsonb,
  lembretes_status jsonb not null default '{}'::jsonb,
  custo_fixo jsonb not null default '{}'::jsonb,
  produtos jsonb not null default '[]'::jsonb,
  config_precificacao jsonb not null default '{}'::jsonb,
  fornecedores jsonb not null default '[]'::jsonb,
  vendas jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table financeiro_dados_teste enable row level security;

drop policy if exists "teste_select_own" on financeiro_dados_teste;
drop policy if exists "teste_insert_own" on financeiro_dados_teste;
drop policy if exists "teste_update_own" on financeiro_dados_teste;

create policy "teste_select_own" on financeiro_dados_teste
  for select using (auth.uid() = user_id);

create policy "teste_insert_own" on financeiro_dados_teste
  for insert with check (auth.uid() = user_id);

create policy "teste_update_own" on financeiro_dados_teste
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
