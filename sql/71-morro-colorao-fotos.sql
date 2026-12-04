-- Salimos · Morro Colorao, 04/12/2026. Cinco fotos de Google Maps; primero las que tienen gente (regla de Óscar):
-- el comedor con gente, el cocinero en la brasa, la barra, el chuletón en la mesa y el algodón de azúcar.
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select 'abcb9510-9082-47ac-8335-70604f496479', null, 'locales/abcb9510-9082-47ac-8335-70604f496479/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = 'abcb9510-9082-47ac-8335-70604f496479');
