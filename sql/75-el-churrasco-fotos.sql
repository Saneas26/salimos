-- Salimos · fotos de El Churrasco Las Palmas y Meloneras, 04/12/2026. Cinco de Google Maps cada uno; casi no hay fotos con gente, así que van primero las que la tienen.
-- Las Palmas: el comedor con la cocina abierta, el camarero con la carne, alguien comiendo, el comedor y la bodega.
-- Meloneras: la terraza de noche con gente, el camarero con los chuletones, el comedor frente al mar, la terraza de día y un entrecot.
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select '9866f7ab-9d49-4406-bb6d-e7e686c39b69', null, 'locales/9866f7ab-9d49-4406-bb6d-e7e686c39b69/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = '9866f7ab-9d49-4406-bb6d-e7e686c39b69');
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select '40f559cf-e5a0-40b4-908f-691dda434752', null, 'locales/40f559cf-e5a0-40b4-908f-691dda434752/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = '40f559cf-e5a0-40b4-908f-691dda434752');
