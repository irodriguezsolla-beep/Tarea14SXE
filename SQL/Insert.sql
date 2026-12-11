insert into visitas_comerciales (cliente_id, fecha, resumen, pedido_conseguido) values
    (48, '2026-12-07', 'Visita comercial inicial', false),
    (14, '2026-12-24', 'Presentacion de presupuesto', false),
    (16, '2026-12-31', 'Cierre de oferta', false);

update visitas_comerciales
set pedido_conseguido = true
where cliente_id = 14;