-- Botón rápido de Nutri: el suplemento marcado sale grande arriba de Hoy (uno a la vez, se elige en Editar).
alter table public.suplementos add column if not exists rapido boolean not null default false;
