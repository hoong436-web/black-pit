begin;
create or replace function public.pit_admin_list() returns table(name text,cash integer,rp integer,wins integer,losses integer) language plpgsql security definer set search_path='' as $$ begin if not public.pit_is_admin() then raise exception 'Admin only'; end if; return query select p.name,p.cash,p.rp,p.wins,p.losses from public.pit_players p order by p.name; end $$;
create or replace function public.pit_admin_codes() returns table(code text,name text,used boolean) language plpgsql security definer set search_path='' as $$ begin if not public.pit_is_admin() then raise exception 'Admin only'; end if; return query select c.code,c.name,c.used from public.pit_codes c order by c.name; end $$;
create or replace function public.pit_admin_revoke(c text) returns void language plpgsql security definer set search_path='' as $$ begin if not public.pit_is_admin() then raise exception 'Admin only'; end if; delete from public.pit_codes where code=c and not used; end $$;
revoke execute on function public.pit_admin_list(),public.pit_admin_codes(),public.pit_admin_revoke(text) from public,anon;
grant execute on function public.pit_admin_list(),public.pit_admin_codes(),public.pit_admin_revoke(text) to authenticated;
commit;
