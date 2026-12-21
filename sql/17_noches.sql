-- Registro de la noche: una fila por noche (fecha = el día en que empieza la noche).
-- Rutina de descanso marcada, horas, cansancio y activación, y a la mañana siguiente
-- cuánto tardó en dormirse, despertares y cómo despertó. La calidad del sueño NO va aquí:
-- sigue en registro_diario.sueno_calidad (la escribe otro chat). Todo opcional.
create table if not exists public.noches (
  fecha            date primary key,
  rutina           text,              -- ids de la rutina cumplidos, 'a|b'
  hora_acoste      time,
  hora_intente     time,
  cansancio        smallint,
  activacion       smallint,
  impulso          smallint,
  meta_cumplida    boolean,
  latencia_min     smallint,
  despertares      smallint,
  estado_despertar text,
  influyo          text,
  updated_at       timestamptz not null default now(),
  constraint noches_escalas_check check (
    (cansancio  is null or cansancio  between 1 and 10) and
    (activacion is null or activacion between 1 and 10) and
    (impulso    is null or impulso    between 1 and 10) and
    (latencia_min is null or latencia_min >= 0) and
    (despertares  is null or despertares  >= 0)
  )
);

alter table public.noches enable row level security;
drop policy if exists solo_laura on public.noches;
create policy solo_laura on public.noches for all to authenticated using (es_laura()) with check (es_laura());
