-- Salimos · fotos de El Rinconcito de Canarias, 20/12/2026. Cinco de Google Maps, con gente primero:
-- el comedor lleno, la terraza al atardecer, la terraza de día, una mesa comiendo y la fachada.
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select '0324dea1-5a44-4fc3-9675-fc6dbc3b9211', null, 'locales/0324dea1-5a44-4fc3-9675-fc6dbc3b9211/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = '0324dea1-5a44-4fc3-9675-fc6dbc3b9211');
select count(*) from salimos.fotos where local_id = '0324dea1-5a44-4fc3-9675-fc6dbc3b9211';
