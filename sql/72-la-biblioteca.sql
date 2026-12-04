-- Salimos · La Biblioteca (Vegueta, enfrente de Morro Colorao), 04/12/2026. Lo pide Óscar.
-- Google Maps del 04/12: «Discoteca La Biblioteca Vegueta», 3,3 ★ con 72 opiniones (por debajo del filtro ★: avisado; va porque lo pide él); 10-20 €; abre a las 23:00.
insert into salimos.locales (nombre, tipo, tipo2, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
select 'La Biblioteca', 'discoteca', 'copas', 'Las Palmas de Gran Canaria', 'Vegueta',
       'Calle Pelota, 21, Las Palmas de Gran Canaria', '634 09 08 18', null, 1::smallint,
       array['Discoteca','Fiestas temáticas','Desde los 18'], 28.1018602, -15.4145414, array['copas','fiesta']
where not exists (select 1 from salimos.locales where nombre = 'La Biblioteca' and barrio = 'Vegueta');
select id from salimos.locales where nombre = 'La Biblioteca' and barrio = 'Vegueta';
