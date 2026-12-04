-- =====================================================================
-- 15_tiktok_shop.sql
-- Comissões de afiliada do TikTok Shop (menu Negócio > TikTok Shop).
-- "pendente" = comissão estimada, ainda não liberada pelo TikTok;
-- "recebida" = já caiu (entra nos totais da Visão geral pela
-- data_recebimento).
-- Pode rodar de novo sem problema.
-- =====================================================================
create table if not exists public.tiktok_comissoes (
  id                uuid primary key default gen_random_uuid(),
  data              date not null default current_date,   -- dia da venda
  produto           text not null default '',
  marca             text not null default '',
  video             text not null default '',             -- link do vídeo ou live
  vendas            int not null default 1,
  valor             numeric(12,2) not null default 0,     -- comissão
  status            text not null default 'pendente',     -- pendente / recebida
  data_recebimento  date,
  notas             text not null default '',
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null default now()
);

alter table public.tiktok_comissoes enable row level security;
drop policy if exists painel_autenticado on public.tiktok_comissoes;
create policy painel_autenticado on public.tiktok_comissoes for all to authenticated using (true) with check (true);
revoke all on public.tiktok_comissoes from anon;
grant select, insert, update, delete on public.tiktok_comissoes to authenticated;
