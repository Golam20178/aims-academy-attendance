grant insert, update, delete on public.programmes to authenticated;

drop policy if exists approved_admin_insert on public.programmes;
create policy approved_admin_insert on public.programmes
  for insert
  to authenticated
  with check ((select private.is_admin()));

drop policy if exists approved_admin_update on public.programmes;
create policy approved_admin_update on public.programmes
  for update
  to authenticated
  using ((select private.is_admin()))
  with check ((select private.is_admin()));

drop policy if exists approved_admin_delete on public.programmes;
create policy approved_admin_delete on public.programmes
  for delete
  to authenticated
  using ((select private.is_admin()));
