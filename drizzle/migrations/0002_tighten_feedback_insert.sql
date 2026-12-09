DROP POLICY IF EXISTS "post feedback" ON public.feedback;
CREATE POLICY "post feedback" ON public.feedback FOR INSERT TO anon, authenticated
WITH CHECK (
  char_length(btrim(nickname)) BETWEEN 1 AND 30
  AND char_length(btrim(body)) BETWEEN 2 AND 1500
  AND EXISTS (SELECT 1 FROM public.stories s WHERE s.id = story_id AND s.status = 'approved')
);