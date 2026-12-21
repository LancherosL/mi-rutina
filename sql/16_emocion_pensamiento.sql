-- Registro emocional complementario: además de la emoción, la palabra fina, qué tan fuerte y
-- dónde se siente, ahora el pensamiento que la acompañaba y qué se necesitaba. Todo opcional.
alter table public.registro_diario
  add column if not exists emocion_pensamiento text,
  add column if not exists emocion_necesidad   text;

alter table public.emociones_momento
  add column if not exists pensamiento text,
  add column if not exists necesidad   text;
