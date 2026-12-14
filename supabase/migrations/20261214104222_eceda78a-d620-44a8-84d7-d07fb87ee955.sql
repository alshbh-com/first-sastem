CREATE OR REPLACE FUNCTION public.cleanup_old_closed_orders(p_excluded_ids uuid[])
RETURNS void
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
  v_days integer := 65;
  v_setting text;
  v_excluded uuid[] := COALESCE(p_excluded_ids, ARRAY[]::uuid[]);
BEGIN
  SELECT value INTO v_setting
  FROM public.app_settings
  WHERE key = 'closed_orders_auto_delete_days'
  LIMIT 1;

  IF v_setting ~ '^[0-9]+$' THEN
    v_days := GREATEST(1, LEAST(v_setting::integer, 3650));
  END IF;

  DELETE FROM public.diary_orders
  WHERE order_id IN (
    SELECT id
    FROM public.orders
    WHERE is_closed = true
      AND updated_at < now() - make_interval(days => v_days)
      AND NOT (id = ANY(v_excluded))
  );

  DELETE FROM public.orders
  WHERE is_closed = true
    AND updated_at < now() - make_interval(days => v_days)
    AND NOT (id = ANY(v_excluded));
END;
$$;
REVOKE ALL ON FUNCTION public.cleanup_old_closed_orders(uuid[]) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.cleanup_old_closed_orders(uuid[]) TO authenticated;