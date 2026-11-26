-- `handle_new_user()` es una función de trigger: la invoca el trigger de
-- `auth.users`, nunca un cliente. Supabase concede EXECUTE a `anon` y
-- `authenticated` al crear una función en `public`, así que quedaba expuesta
-- como RPC pública (`/rest/v1/rpc/handle_new_user`), tal y como avisa el asesor
-- de seguridad (lint 0028).
--
-- Revocar el privilegio no afecta al trigger: Postgres no comprueba EXECUTE al
-- disparar una función de trigger, solo al invocarla directamente.

revoke all on function public.handle_new_user() from public;
revoke all on function public.handle_new_user() from anon;
revoke all on function public.handle_new_user() from authenticated;
