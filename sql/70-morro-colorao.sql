-- Salimos · Morro Colorao (Vegueta, Las Palmas de Gran Canaria), 04/12/2026. Lo pide Óscar (cenó ahí el 03/12; restaurante del grupo KiKong).
-- Google Maps del 04/12: 4,5 ★ con 609 opiniones; 20-60 € por persona; cierra a las 0:00. Óscar lo votará él desde la papeleta.
insert into salimos.locales (nombre, tipo, tipo2, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
select 'Morro Colorao', 'restaurante', null, 'Las Palmas de Gran Canaria', 'Vegueta',
       'Calle Pelota, 16, Las Palmas de Gran Canaria', '828 05 14 38', 'https://morrocolorao.com', 3::smallint,
       array['Brasa','Arroces','Carnes'], 28.1020278, -15.4144813, array['comida','cena']
where not exists (select 1 from salimos.locales where nombre ilike 'morro colora%');
select id from salimos.locales where nombre = 'Morro Colorao';
