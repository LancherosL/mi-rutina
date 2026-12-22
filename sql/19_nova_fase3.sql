-- Nova · catálogo de la Fase 3 (Reintroducción): de pie, unos 30 minutos en tres bloques
-- (caminar, fuerza de pie, equilibrio y calma). Solo filas nuevas, sin cambiar la tabla.
-- suave = entra a la versión suave; minima = entra a "Sólo respirar y moverte".
-- Los ejercicios de la fisio van como filas con zona 'fisio' (no están aquí: se cargan como
-- los indique su fisioterapeuta). Cuando existen, la app quita el tramo de fuerza y core.
insert into public.nova_catalogo_ejercicios (fase, zona, nombre, descripcion, contraindicaciones, dosis, orden, suave, minima)
select * from (values
  ('3','respiración','Respiración 4-6',
   'De pie o sentada. Inhala por la nariz en 4, exhala lento por la boca en 6.',
   null, '2 min', 1, true, true),
  ('3','movilidad','Cuello y hombros',
   'Inclina la oreja al hombro (5 por lado), luego círculos de hombros hacia atrás.',
   null, '2 min', 2, true, true),
  ('3','caminar','Caminar o trotar suave',
   'A ritmo de conversación: puedes hablar sin quedarte sin aire. Camina, y si el pie lo permite, alterna tramos de trote suave. Afuera o, si hace mucho frío, dentro de la casa.',
   'Si el pie duele más de 4/10, para el trote y sigue caminando; si sigue doliendo, deja la caminata para otro momento.', '12 min', 3, true, false),
  ('3','fuerza','Sentadilla a la silla',
   'De pie frente a una silla. Baja despacio hasta rozarla con la cola y vuelve a subir, peso repartido en los dos pies.',
   'Si el pie duele más de 4/10, baja menos o pasa a la versión suave.', '2 × 10', 4, false, false),
  ('3','fuerza','Puente de glúteo',
   'Acostada boca arriba, rodillas dobladas y pies apoyados. Sube la cadera, aprieta glúteos 2 s y baja lento.',
   'Si molesta el pie al apoyarlo, sepáralo un poco más del cuerpo.', '2 × 10', 5, true, false),
  ('3','fuerza','Talones arriba con apoyo',
   'De pie, manos en la pared o en el respaldo de una silla. Sube a puntas de pie y baja lento.',
   'Si el pie duele más de 4/10, para. Empieza con poco recorrido.', '2 × 10', 6, false, false),
  ('3','fuerza','Flexiones en la pared',
   'De frente a la pared, manos a la altura del pecho. Dobla los codos hasta acercarte y empuja de vuelta.',
   null, '2 × 10', 7, true, false),
  ('3','fuerza','Remo con toalla',
   'Toalla agarrada con las dos manos al frente. Jálala como para romperla y lleva los codos atrás.',
   null, '5 × 10 s', 8, true, false),
  ('3','core','Plancha corta',
   'Antebrazos en el piso y rodillas apoyadas. Cuerpo recto de rodillas a cabeza, respira.',
   'Si tira de la espalda baja, acorta el tiempo.', '3 × 15 s', 9, false, false),
  ('3','equilibrio','Apoyo en un pie',
   'De pie junto a la pared, una mano apoyada. Levanta un pie y sostente; cambia de lado.',
   'Siempre con la mano en la pared. Si el pie duele más de 4/10, para.', '3 × 20 s', 10, true, false),
  ('3','respiración','Cierre: respiración 4-6',
   'Igual que al inicio. Nota cómo quedó el cuerpo y el ánimo.',
   null, '1 min', 11, true, true)
) as v(fase, zona, nombre, descripcion, contraindicaciones, dosis, orden, suave, minima)
where not exists (select 1 from public.nova_catalogo_ejercicios where fase = '3');
