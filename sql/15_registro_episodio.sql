-- Registro de episodio más completo en `cigarrillos` (consumo) y `olas` (gana que pasó sin consumo).
-- Todo opcional. Las listas de opciones viven en `guia_privada`, no aquí.
-- La intensidad (`fuerza`) pasa a escala 1–10 desde dic 2026 (los registros de 1–5 se convirtieron ×2).

alter table public.cigarrillos
  add column if not exists contexto               text,     -- dónde / con quién / qué hacía (id de la lista o texto libre)
  add column if not exists op_motivacional        text,     -- con qué venía cargando (cansancio, estrés…)
  add column if not exists emocion                text,
  add column if not exists pensamiento            text,
  add column if not exists demora_min             smallint, -- cuánto esperó antes
  add column if not exists fuerza_despues         smallint, -- intensidad al reevaluar (1–10)
  add column if not exists que_ayudo              text,     -- alternativa(s) realizada(s), 'a|b'
  add column if not exists consecuencia_inmediata text,
  add column if not exists consecuencia_posterior text,     -- al día siguiente
  add column if not exists aprendizaje            text;

alter table public.olas
  add column if not exists contexto               text,
  add column if not exists op_motivacional        text,
  add column if not exists emocion                text,
  add column if not exists pensamiento            text,
  add column if not exists demora_min             smallint,
  add column if not exists fuerza_despues         smallint,
  add column if not exists consecuencia_inmediata text,
  add column if not exists consecuencia_posterior text,
  add column if not exists aprendizaje            text,
  add column if not exists resultado              text;     -- 'no' (no consumí) | 'pospuse'

alter table public.cigarrillos drop constraint if exists cigarrillos_escalas_check;
alter table public.cigarrillos add constraint cigarrillos_escalas_check check (
  (fuerza is null or fuerza between 1 and 10) and
  (fuerza_despues is null or fuerza_despues between 1 and 10) and
  (demora_min is null or demora_min >= 0));

alter table public.olas drop constraint if exists olas_escalas_check;
alter table public.olas add constraint olas_escalas_check check (
  (fuerza is null or fuerza between 1 and 10) and
  (fuerza_despues is null or fuerza_despues between 1 and 10) and
  (demora_min is null or demora_min >= 0) and
  (resultado is null or resultado in ('no','pospuse')));
