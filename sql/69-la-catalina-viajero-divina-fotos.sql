-- Salimos · fotos de La Catalina, El Viajero y La Divina, 04/12/2026. Cinco de Google Maps cada uno; primero las que tienen gente (regla de Óscar).
-- La Catalina: terraza llena, la barra llena, la terraza bajo las sombrillas, la terraza de noche y un saxofonista.
-- El Viajero: gente en la barra, la terraza con gente, la barra, el salón y la fachada.
-- La Divina: barra con gente, pareja bailando, la pista, bailando junto a la barra y la fachada.
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select '3b2e7ca2-6090-4d8c-84a3-ab95e4f791a5', null, 'locales/3b2e7ca2-6090-4d8c-84a3-ab95e4f791a5/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = '3b2e7ca2-6090-4d8c-84a3-ab95e4f791a5');
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select 'ffcc080f-12b3-42bd-b19c-6f1f437c228d', null, 'locales/ffcc080f-12b3-42bd-b19c-6f1f437c228d/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = 'ffcc080f-12b3-42bd-b19c-6f1f437c228d');
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select '6b373179-311f-47f8-b0d3-d2b26904539b', null, 'locales/6b373179-311f-47f8-b0d3-d2b26904539b/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = '6b373179-311f-47f8-b0d3-d2b26904539b');
