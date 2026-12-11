-- REINICIO TOTAL DE DATOS DE BLOOM ACCESORIOS
-- ATENCION: IRREVERSIBLE. Ejecutar solo si se desea perder todos los datos de BLOOM.
-- Elimina las tablas de la aplicación y sus registros. No elimina el proyecto Supabase.

drop table if exists public.loyalty_stamps cascade;
drop table if exists public.loyalty_rewards cascade;
drop table if exists public.loyalty_customers cascade;
drop table if exists public.loyalty_settings cascade;
drop table if exists public.orders cascade;
drop table if exists public.payment_settings cascade;
drop table if exists public.bank_accounts cascade;
drop table if exists public.products cascade;
drop table if exists public.admins cascade;

-- Elimina archivos del bucket de imágenes de productos y el bucket.
delete from storage.objects where bucket_id = 'product-images';
delete from storage.buckets where id = 'product-images';

-- NOTA: Los usuarios de Authentication se eliminan aparte desde
-- Supabase Dashboard > Authentication > Users.
