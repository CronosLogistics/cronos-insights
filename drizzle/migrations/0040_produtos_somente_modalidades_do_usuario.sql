DROP POLICY IF EXISTS "Autenticados podem consultar produtos" ON public.produtos;

CREATE POLICY "Usuario consulta suas modalidades; admin consulta todas"
ON public.produtos
FOR SELECT
TO authenticated
USING (
  public.tem_papel(auth.uid(), 'admin'::public.app_role)
  OR codigo = ANY (public.produtos_do_usuario())
);