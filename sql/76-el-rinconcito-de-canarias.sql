-- Salimos · El Rinconcito de Canarias, Puerto Rico (Mogán), 20/12/2026. Lo pide Óscar como «Rincón Canario de Puerto Rico».
-- El «Restaurante Rincón Canario» de verdad está en la Playa del Águila (San Agustín); Óscar confirma que es este de Puerto Rico.
-- Google Maps del 20/12: 4,4 ★ (255), 20-30 €. De 11:00 a 20:00, cierra los lunes. Terraza junto al puerto deportivo.
insert into salimos.locales (nombre, tipo, tipo2, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
select v.* from (values
 ('El Rinconcito de Canarias', 'restaurante', 'terraza', 'Mogán', 'Puerto Rico', 'C. Juan Díaz Rodríguez, 14, Puerto Rico', '635 97 08 21', null, 2::smallint,
  array['Cocina canaria','Terraza junto al puerto','Churros de pescado','Abre de 11:00 a 20:00'], 27.7820605, -15.7095242, array['comida','tapeo'])
) v(nombre, tipo, tipo2, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
where not exists (select 1 from salimos.locales l where l.nombre = v.nombre);
select id, nombre from salimos.locales where nombre = 'El Rinconcito de Canarias';
