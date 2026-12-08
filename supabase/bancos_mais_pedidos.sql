-- Cria a "tabela" bancos_mais_pedidos, sempre atualizada, para ver no Table Editor.
-- Rode uma vez no SQL Editor do Supabase.
create or replace view public.bancos_mais_pedidos
with (security_invoker = true) as
select initcap(lower(trim(name))) as banco,
       count(*) as pedidos,
       max(created_at) as ultimo_pedido
from public.bank_requests
group by 1
order by 2 desc;

-- Só você vê pelo painel; o site e visitantes não conseguem ler.
revoke all on public.bancos_mais_pedidos from anon, authenticated;
