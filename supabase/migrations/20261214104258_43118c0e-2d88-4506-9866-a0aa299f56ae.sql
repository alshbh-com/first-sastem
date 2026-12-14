REVOKE ALL ON FUNCTION public.cleanup_old_closed_orders() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.cleanup_old_closed_orders() TO service_role;