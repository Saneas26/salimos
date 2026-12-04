-- Salimos · El Churrasco, la cadena de carnes a la brasa: Las Palmas (Olof Palme 33) y Meloneras (Boulevard El Faro), 04/12/2026. Lo pide Óscar.
-- Óscar ha oído que también lo llaman «Riofrío»; no hay rastro de ese nombre ni en Google Maps ni en la web: no se pone.
-- Google Maps del 04/12: Las Palmas 4,5 ★ (2.977), 30-60 €; Meloneras 4,1 ★ (3.479), 30-80 €. Los dos cierran a las 0:00.
insert into salimos.locales (nombre, tipo, tipo2, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
select v.* from (values
 ('El Churrasco Las Palmas', 'restaurante', null, 'Las Palmas de Gran Canaria', 'Mesa y López', 'Calle Olof Palme, 33, Las Palmas de Gran Canaria', '928 27 20 77', 'https://elchurrascorestaurante.com', 3::smallint,
  array['Carnes a la brasa','Cortes argentinos','Vinos'], 28.1345599, -15.4362021, array['comida','cena']),
 ('El Churrasco Meloneras', 'restaurante', 'terraza', 'San Bartolomé de Tirajana', 'Meloneras · Boulevard El Faro', 'Bulevar de Meloneras, C. Mar Mediterráneo, s/n (junto al Lopesan Costa Meloneras), Maspalomas', '928 14 88 83', 'https://elchurrascorestaurante.com', 3::smallint,
  array['Carnes a la brasa','Vistas al mar','Atardecer'], 27.7362253, -15.6008705, array['comida','cena'])
) v(nombre, tipo, tipo2, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
where not exists (select 1 from salimos.locales l where l.nombre = v.nombre);
select id, nombre from salimos.locales where nombre like 'El Churrasco%' order by nombre;
