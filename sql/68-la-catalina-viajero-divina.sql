-- Salimos · tres sitios de Las Palmas que le recomendaron a Óscar, 04/12/2026.
-- Google Maps del 04/12:
--   La Catalina: 3,7 ★ (603), por debajo del filtro ★ (avisado; va porque lo pide él); 20-30 €; cierra a las 2:00.
--   El Viajero: 4,0 ★ (985); pub Gin & Vodka Club con terraza; 10-20 €; abre a las 16:00.
--   Disco La Divina: 4,1 ★ (613); discoteca; 10-40 €; abre a las 23:00 y cierra a las 6:00 (según Óscar).
insert into salimos.locales (nombre, tipo, tipo2, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
select v.* from (values
 ('La Catalina', 'terraza', 'copas', 'Las Palmas de Gran Canaria', 'Santa Catalina · Parque', 'Calle Ripoche, 1 (Parque de Santa Catalina), Las Palmas de Gran Canaria', '608 40 55 81', null, 2::smallint,
  array['Terraza en el parque','Música los fines de semana','Tapas'], 28.1403965, -15.4313063, array['tardeo','copas']),
 ('El Viajero', 'copas', 'terraza', 'Las Palmas de Gran Canaria', 'Santa Catalina', 'Calle los Martínez de Escobar, 8, Las Palmas de Gran Canaria', '696 72 89 92', null, 1::smallint,
  array['Gin tonic','Mojitos','Terraza'], 28.1382558, -15.4318261, array['tardeo','copas']),
 ('La Divina', 'discoteca', 'copas', 'Las Palmas de Gran Canaria', 'Mesa y López', 'Calle Olof Palme, 38, Las Palmas de Gran Canaria', '690 95 39 90', null, 2::smallint,
  array['Hasta las 6:00','Música de los 80 y 90','Salsa y bachata'], 28.1342226, -15.4362376, array['copas','fiesta'])
) v(nombre, tipo, tipo2, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
where not exists (select 1 from salimos.locales l where l.nombre = v.nombre and l.municipio = v.municipio);
select id, nombre from salimos.locales where nombre in ('La Catalina','El Viajero','La Divina');
