-- Salimos · fotos de Lambada Records Bar, 30/12/2026. Cinco de Google Maps, todas con gente:
-- el vermut en la terraza, la entrada de noche, la puerta llena, las mesas junto a los vinilos y la barra.
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select 'ff17a2d0-a231-42a7-ba44-85cf8a4ca73f', null, 'locales/ff17a2d0-a231-42a7-ba44-85cf8a4ca73f/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = 'ff17a2d0-a231-42a7-ba44-85cf8a4ca73f');
select count(*) from salimos.fotos where local_id = 'ff17a2d0-a231-42a7-ba44-85cf8a4ca73f';
