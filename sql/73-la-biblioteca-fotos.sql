-- Salimos · La Biblioteca, 04/12/2026. Cinco fotos de Google Maps, todas con gente: la pista llena, gente bailando, un grupo en la entrada, otro grupo en la barra y el DJ.
insert into salimos.fotos (local_id, usuario_id, ruta, origen, credito, creado)
select '2ef0c0e9-f27e-4250-b5ac-7aa566aa0039', null, 'locales/2ef0c0e9-f27e-4250-b5ac-7aa566aa0039/f' || n || '.jpg', 'local', 'Foto de Google Maps', now() - (n - 1) * interval '1 minute'
from generate_series(1, 5) n
where not exists (select 1 from salimos.fotos where local_id = '2ef0c0e9-f27e-4250-b5ac-7aa566aa0039');
