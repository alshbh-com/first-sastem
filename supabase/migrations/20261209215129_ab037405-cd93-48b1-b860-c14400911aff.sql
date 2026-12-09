ALTER POLICY "Authenticated can read offices" ON public.offices USING (
  public.has_role((select auth.uid()), 'owner'::public.app_role)
  OR public.has_role((select auth.uid()), 'admin'::public.app_role)
  OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
  OR public.has_role((select auth.uid()), 'office'::public.app_role)
  OR public.has_role((select auth.uid()), 'branch'::public.app_role)
  OR public.has_role((select auth.uid()), 'courier'::public.app_role)
);

ALTER POLICY "Auth read dcd" ON public.daily_closing_diaries USING (
  public.is_owner_or_admin((select auth.uid()))
  OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
);

ALTER POLICY "Auth read dce" ON public.daily_closing_entries USING (
  public.is_owner_or_admin((select auth.uid()))
  OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
);

ALTER POLICY "Authenticated can read companies" ON public.companies USING (
  public.has_role((select auth.uid()), 'owner'::public.app_role)
  OR public.has_role((select auth.uid()), 'admin'::public.app_role)
  OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
  OR public.has_role((select auth.uid()), 'office'::public.app_role)
  OR public.has_role((select auth.uid()), 'branch'::public.app_role)
  OR public.has_role((select auth.uid()), 'courier'::public.app_role)
);

ALTER POLICY "Authenticated can read customers" ON public.customers USING (
  public.has_role((select auth.uid()), 'owner'::public.app_role)
  OR public.has_role((select auth.uid()), 'admin'::public.app_role)
  OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
  OR public.has_role((select auth.uid()), 'office'::public.app_role)
  OR public.has_role((select auth.uid()), 'branch'::public.app_role)
  OR public.has_role((select auth.uid()), 'courier'::public.app_role)
);

ALTER POLICY "Authenticated can read profiles" ON public.profiles USING (
  public.has_role((select auth.uid()), 'owner'::public.app_role)
  OR public.has_role((select auth.uid()), 'admin'::public.app_role)
  OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
  OR public.has_role((select auth.uid()), 'office'::public.app_role)
  OR public.has_role((select auth.uid()), 'branch'::public.app_role)
  OR public.has_role((select auth.uid()), 'courier'::public.app_role)
);

ALTER POLICY "Authenticated can insert logs" ON public.activity_logs WITH CHECK (
  user_id = (select auth.uid())
  AND (
    public.has_role((select auth.uid()), 'owner'::public.app_role)
    OR public.has_role((select auth.uid()), 'admin'::public.app_role)
    OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
    OR public.has_role((select auth.uid()), 'office'::public.app_role)
    OR public.has_role((select auth.uid()), 'branch'::public.app_role)
    OR public.has_role((select auth.uid()), 'courier'::public.app_role)
  )
);

ALTER POLICY "Authenticated can read roles" ON public.user_roles USING (
  user_id = (select auth.uid())
  OR public.has_role((select auth.uid()), 'owner'::public.app_role)
  OR public.has_role((select auth.uid()), 'admin'::public.app_role)
  OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
  OR public.has_role((select auth.uid()), 'office'::public.app_role)
  OR public.has_role((select auth.uid()), 'branch'::public.app_role)
  OR public.has_role((select auth.uid()), 'courier'::public.app_role)
);

ALTER POLICY "Authenticated can read inventory" ON public.inventory_items USING (
  public.has_role((select auth.uid()), 'owner'::public.app_role)
  OR public.has_role((select auth.uid()), 'admin'::public.app_role)
  OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
  OR public.has_role((select auth.uid()), 'office'::public.app_role)
  OR public.has_role((select auth.uid()), 'branch'::public.app_role)
  OR public.has_role((select auth.uid()), 'courier'::public.app_role)
);

ALTER POLICY "Authenticated can read order notes" ON public.order_notes USING (
  (
    public.has_role((select auth.uid()), 'owner'::public.app_role)
    OR public.has_role((select auth.uid()), 'admin'::public.app_role)
    OR public.has_role((select auth.uid()), 'moderator'::public.app_role)
    OR public.has_role((select auth.uid()), 'office'::public.app_role)
    OR public.has_role((select auth.uid()), 'branch'::public.app_role)
    OR public.has_role((select auth.uid()), 'courier'::public.app_role)
  )
  AND EXISTS (
    SELECT 1 FROM public.orders AS visible_order
    WHERE visible_order.id = order_notes.order_id
  )
);

ALTER POLICY "Authenticated can read settings" ON public.app_settings USING (
  public.is_owner_or_admin((select auth.uid()))
  OR (
    key <> 'accounting_password'
    AND (
      left(key, 19) <> 'courier_commission_'
      OR key = 'courier_commission_' || (select auth.uid())::text
    )
    AND (
      public.has_role((select auth.uid()), 'moderator'::public.app_role)
      OR public.has_role((select auth.uid()), 'office'::public.app_role)
      OR public.has_role((select auth.uid()), 'branch'::public.app_role)
      OR public.has_role((select auth.uid()), 'courier'::public.app_role)
    )
  )
);