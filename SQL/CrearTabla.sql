create table visitas_comerciales (
    id serial primary key,                                 cliente_id int references res_partner(id),
    fecha date,
    resumen varchar(200),
    pedido_conseguido boolean default false
);