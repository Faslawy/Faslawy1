-- Restrict business RPCs to authenticated callers. The functions still perform
-- their own tenant/role checks; this removes unnecessary Data API exposure.
REVOKE ALL ON FUNCTION public.create_student_with_limit(UUID, TEXT, TEXT, TEXT, TEXT, TEXT) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.create_group_with_limit(UUID, TEXT, TEXT, TEXT, INTEGER) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.create_exam_with_limit(UUID, UUID, TEXT, TEXT, DATE, NUMERIC, TEXT) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.record_attendance_idempotent(UUID, UUID, UUID, TEXT, UUID, TIMESTAMPTZ) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.reverse_payment_atomic(UUID, UUID, TEXT) FROM PUBLIC, anon;

GRANT EXECUTE ON FUNCTION public.create_student_with_limit(UUID, TEXT, TEXT, TEXT, TEXT, TEXT) TO authenticated;
GRANT EXECUTE ON FUNCTION public.create_group_with_limit(UUID, TEXT, TEXT, TEXT, INTEGER) TO authenticated;
GRANT EXECUTE ON FUNCTION public.create_exam_with_limit(UUID, UUID, TEXT, TEXT, DATE, NUMERIC, TEXT) TO authenticated;
GRANT EXECUTE ON FUNCTION public.record_attendance_idempotent(UUID, UUID, UUID, TEXT, UUID, TIMESTAMPTZ) TO authenticated;
GRANT EXECUTE ON FUNCTION public.reverse_payment_atomic(UUID, UUID, TEXT) TO authenticated;
