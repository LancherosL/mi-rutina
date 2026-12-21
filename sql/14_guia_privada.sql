-- Contenido privado que las apps leen después de iniciar sesión: textos de guía y
-- listas de opciones. Así el código (repo público) no lleva ese texto.
-- Cada fila es un bloque: clave + contenido en JSON. Solo esquema: el contenido no va aquí.
create table if not exists public.guia_privada (
  clave       text primary key,
  contenido   jsonb not null,
  actualizado timestamptz not null default now()
);

alter table public.guia_privada enable row level security;
drop policy if exists solo_laura on public.guia_privada;
create policy solo_laura on public.guia_privada for all to authenticated using (es_laura()) with check (es_laura());
