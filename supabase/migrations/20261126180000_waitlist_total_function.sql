-- La vista `waitlist_count` exponía el total con `SECURITY DEFINER`, propiedad que
-- el asesor de seguridad marca como ERROR (lint 0010): la vista se evalúa con los
-- permisos y las RLS de quien la creó, no de quien consulta. Aquí eso era
-- intencionado —`waitlist` solo tiene política de INSERT, así que con los permisos
-- del que consulta el recuento sería siempre 0—, pero una vista no es la forma de
-- hacerlo.
--
-- Se sustituye por una función que devuelve **solo un número**. Expone lo mismo
-- que antes (el total, nada de filas ni de correos), quita el aviso ERROR y sigue
-- el patrón que ya usa `join_waitlist` en este esquema.

create or replace function public.waitlist_total()
returns integer
language sql
security definer
set search_path to 'public'
as $function$
  select count(*)::integer from public.waitlist;
$function$;

revoke all on function public.waitlist_total() from public;
grant execute on function public.waitlist_total() to anon, authenticated;

drop view if exists public.waitlist_count;
