-- Salimos · 20/12/2026: al añadir un sitio, quien lo propone elige también sus momentos (café, tapeo, comida, cena,
-- tardeo, copas, fiesta). Se guardan en la recomendación para darlo de alta con ellos. Opcional: se puede dejar vacío.
alter table salimos.recomendaciones add column if not exists momentos text[];

drop function if exists public.salimos_recomendar(text, text, text, text);
create or replace function public.salimos_recomendar(p_nombre text, p_tipo text, p_municipio text, p_direccion text, p_momentos text[] default null)
 returns text
 language plpgsql
 security definer
 set search_path to 'salimos', 'public'
as $function$
declare v_hoy int; v_mom text[];
begin
  if auth.uid() is null then raise exception 'Hace falta entrar con tu correo.'; end if;
  if not exists (select 1 from salimos.perfiles where id = auth.uid()) then raise exception 'Falta confirmar que tienes 18 años o más.'; end if;
  if p_tipo not in ('restaurante','guachinche','terraza','copas','musica','discoteca','vinoteca','tardeo','cafe') then raise exception 'Tipo de sitio no válido.'; end if;
  select array_agg(distinct m) into v_mom from unnest(coalesce(p_momentos, '{}')) m
   where m in ('cafe','tapeo','comida','cena','tardeo','copas','fiesta');
  select count(*) into v_hoy from salimos.recomendaciones where usuario_id = auth.uid() and creado > now() - interval '1 day';
  if v_hoy >= 10 then raise exception 'Ya has recomendado muchos sitios hoy. Gracias, sigue mañana.'; end if;
  insert into salimos.recomendaciones (usuario_id, nombre, tipo, municipio, direccion, momentos)
  values (auth.uid(), btrim(p_nombre), p_tipo, p_municipio, nullif(btrim(coalesce(p_direccion, '')), ''), v_mom);
  return 'ok';
end $function$;

revoke all on function public.salimos_recomendar(text, text, text, text, text[]) from public, anon, authenticated;
grant execute on function public.salimos_recomendar(text, text, text, text, text[]) to authenticated;
notify pgrst, 'reload schema';
select 'momentos al añadir listo' as resultado;
