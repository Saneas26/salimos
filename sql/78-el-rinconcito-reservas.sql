-- Salimos · El Rinconcito de Canarias, 20/12/2026: Óscar corrige que SÍ admiten reservas, comidas y cenas de grupo.
update salimos.locales set momentos = array['comida','cena','tapeo'],
 etiquetas = array['Cocina canaria','Terraza junto al puerto','Churros de pescado','Reservas y grupos']
 where id='0324dea1-5a44-4fc3-9675-fc6dbc3b9211';
