-- Tabela com os nomes de bancos que as pessoas digitam quando o banco delas não está na lista.
-- Anônimo: guarda só o nome do banco, o idioma e a data. Rode uma vez no SQL Editor do Supabase.
create table if not exists public.bank_requests (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 2 and 60),
  lang text check (lang in ('pt','en')),
  created_at timestamptz not null default now()
);

alter table public.bank_requests enable row level security;

-- O site só pode ADICIONAR nomes; ninguém de fora consegue ler a lista.
drop policy if exists "site can add bank names" on public.bank_requests;
create policy "site can add bank names" on public.bank_requests
  for insert to anon, authenticated with check (true);

grant insert on public.bank_requests to anon, authenticated;

-- Para ver os bancos mais pedidos, rode esta consulta separada:
-- select initcap(lower(trim(name))) as banco, count(*) as pedidos
-- from public.bank_requests group by 1 order by 2 desc;
