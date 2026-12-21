-- Balance de la semana: lo que se escribe al cerrar cada semana (reflexión y preguntas de
-- cierre). Las preguntas viven en guia_privada; aquí solo van las respuestas, por id.
-- Los indicadores y los puntos NO se guardan: se calculan de los registros.
create table if not exists public.balance_semanal (
  semana      date primary key,              -- el lunes de la semana
  respuestas  jsonb not null default '{}'::jsonb,
  updated_at  timestamptz not null default now()
);

alter table public.balance_semanal enable row level security;
drop policy if exists solo_laura on public.balance_semanal;
create policy solo_laura on public.balance_semanal for all to authenticated using (es_laura()) with check (es_laura());
