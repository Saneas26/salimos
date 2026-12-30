-- Salimos · Lambada Records Bar (Las Palmas), 30/12/2026. Lo pide Óscar. Bar y tienda de vinilos: café, vermut, cerveza y copas.
-- Google Maps del 30/12: 4,7 ★ (426), sin precio publicado. L 17:30-23:00; M 11:30-14:30 y 17:30-23:00; S 12:30-0:30; D 12:30-21:00.
insert into salimos.locales (nombre, tipo, tipo2, tipo3, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
select v.* from (values
 ('Lambada Records Bar', 'copas', 'musica', 'cafe', 'Las Palmas de Gran Canaria', 'Guanarteme · Las Canteras', 'C. Joaquín Costa, 5, Las Palmas de Gran Canaria', '623 55 25 57', null::text, null::smallint,
  array['Vinilos a la venta','Vermut','Café de especialidad','Admite mascotas'], 28.1370768, -15.4341512, array['cafe','tardeo','copas'])
) v(nombre, tipo, tipo2, tipo3, municipio, barrio, direccion, telefono, web, precio, etiquetas, lat, lng, momentos)
where not exists (select 1 from salimos.locales l where l.nombre = v.nombre);
select id, nombre from salimos.locales where nombre = 'Lambada Records Bar';
