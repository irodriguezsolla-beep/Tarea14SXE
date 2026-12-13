
| Ayudas                                                            | Causa                         | Menciones                                                       |
|-------------------------------------------------------------------|-------------------------------|-----------------------------------------------------------------|
| Para hacer las consultas me ayude de IA cuando estuve desesperado | Errores de sintaxis           | IA                                                              |
| Para estructurar las consultas o corecciones.                     | No saber como empezar o segir | Pregunte Alan, Adrian y a mi madre (Diana) que me llamo inútil. |
| Para hacer el readme me use de gia el de Alan                     ||Alan |
### EJERCICIO 1. COPIA Y RESTAURACIÓN. captura del gestor con demo y demo_rest en la lista, y captura del recuento en las dos bases. Las copias no se suben al repositorio.

Captura del gestor con demo y demo_rest en la lista:
![captura del gestor con demo y demo_rest .png](Fotos/captura%20del%20gestor%20con%20demo%20y%20demo_rest%20.png)

Captura del recuento

![RecuentoDemo.png](Fotos/RecuentoDemo.png)

![RecuentoDemo_rest.png](Fotos/RecuentoDemo_rest.png)


### EJERCICIO 2. CONSULTAS. Las capturas de la ejecución en pgadmin donde se vea la consulta y el resultado de la misma, además de cada consulta y de la vista. La captura de la lista agrupada de Odoo junto al resultado de C2. Nombra tres tablas con las que se relaciona account_move (míralo en la pestaña SQL de la tabla en pgAdmin) e indica qué columna enlaza una persona con su empresa.


Consulta 1

![C1correción.png](Fotos/C1correci%C3%B3n.png)

Consulta 2

![Consulta2.png](Fotos/Consulta2.png)

Consulta 3

![Consulta3.png](Fotos/Consulta3.png)

Consulta 4

![Consulta4.png](Fotos/Consulta4.png)

C2 como vista
![ViewC2.png](Fotos/ViewC2.png)

La captura de la lista agrupada de Odoo junto al resultado de C2

![Consulta2.png](Fotos/Consulta2.png)
![OdooC2.png](Fotos/OdooC2.png)


Tres tablas con las que se relaciona account_move:

res_partner

res_company

res_users

Columna que enlaza persona y empresa:
Es la columna parent_id, que está dentro de la misma tabla res_partner. Funciona así porque las empresas principales dejan ese campo vacío al ser ellas la ficha principal, mientras que las personas que trabajan en esa empresa tienen puesto ahí el id de su empresa para quedar vinculadas a ella.

### EJERCICIO 3. MODIFICACIÓN. las sentencias necesarias para llevar a cabo este apartado, con capturas del resultado, del error de clave foránea y de la ficha modificada en Odoo, Explica en el README, en dos o tres líneas, por qué PostgreSQL rechaza la inserción y por qué no conviene modificar facturas por SQL.

Crea la tabla visitas_comerciales con un identificador autonumérico como
clave primaria, el cliente como clave foránea a res_partner(id), la fecha de la
visita, un resumen de hasta 200 caracteres y un booleano pedido_conseguido
que por defecto sea falso.

![CrearTAbla.png](Fotos/CrearTAbla.png)

Inserta tres visitas a empresas de la demo (busca antes sus id) y marca una
como pedido conseguido con un UPDATE.

![Insert.png](Fotos/Insert.png)
![Update.png](Fotos/Update.png)

Borra una de las visitas con un DELETE. Después intenta insertar una visita con
un id de cliente que no exista y copia el error. 

![DeleteCorregido.png](Fotos/DeleteCorregido.png)

![ErrorInsert.png](Fotos/ErrorInsert.png)

El error salta porque intentamos guardar una visita asignada al cliente número 999999, pero la base de datos bloquea el guardado 
porque ese cliente no existe en el sistema.

Error:
```Terminal
ERROR:  insert or update on table "visitas_comerciales" violates foreign key constraint "visitas_comerciales_cliente_id_fkey"
Key (cliente_id)=(999999) is not present in table "res_partner". 

SQL state: 23503
Detail: Key (cliente_id)=(999999) is not present in table "res_partner".
```

Elige una empresa de la demo con personas de contacto. Cambia con un solo
UPDATE, usando replace, el dominio del correo de la empresa y de sus
personas. Comprueba en Odoo, entrando en demo_rest, que el cambio se ve
en las fichas.

Seleción de la empresa:

![SeleciónEmpresa.png](Fotos/Seleci%C3%B3nEmpresa.png)

Antes del cambio:

![DemostracónOdooEmpresa.png](Fotos/Demostrac%C3%B3nOdooEmpresa.png)

Codigo Update: el pinto que aparece en el codigo despues del@ es un punto q se me coló después de lanzar el código

![Update2.png](Fotos/Update2.png)

Después del cabio:

![DespuesDelcambio.png](Fotos/DespuesDelcambio.png)

Explica en el README, en dos o tres líneas, por qué PostgreSQL rechaza la inserción y por
qué no conviene modificar facturas por SQL.

PostgreSQL rechaza inserción para impedir la creación de un cliente que no existe 
así evitando datos sin dueño.

Según Diana(Mi madre) no se tocan desde la base de datos porque si no Odoo no se entera de los cambios
y deja las cuentas y los impuestos descuadrados. Ilegalidades que puedes cometer sin querer manipulación o alteración de registros contables,
falsedad documental, fraude fiscal o evasión de impuestos, entre otros delitos.


### EJERCICIO 4. RENDIMIENTO. captura de docker stats mientras se crea la tabla y de los dos EXPLAIN ANALYZE. En el README:
● Una tabla con el tipo de recorrido y el Execution Time, sin índice y con índice;
● Cuánto tardaron R1 y el CREATE INDEX (pgAdmin lo indica abajo al terminar cada
sentencia);
● Una conclusión de dos líneas: ¿qué contenedor consumió más CPU y memoria
durante la carga y qué cuesta tener un índice?

R1

![R1.png](Fotos/R1.png)

R2
Sin índice

![Mide SIN índice.png](Fotos/Mide%20SIN%20%C3%ADndice.png)

Crear índice

![CrearIndice.png](Fotos/CrearIndice.png)

Con índice

![ConIndice.png](Fotos/ConIndice.png)

Tabla de tiempos

| Indice |Recorido| Tiempo     |
|--------|----|------------|
| No     |Parallel Seq Scan| 164.804 ms |
| SI     |Bitmap Heap Scan| 0.702 ms   |

Tiempos de Creación
- Creación de la tabla: 11.07 segundos
- Creación del índice: 4.52 segundos


Conclusión:

Durante la carga de los cinco millones de registros, el contenedor que más trabajó fue el de PostgreSQL, subiendo su memoria RAM de 415 MiB a 490 MiB y alcanzando un 0,58% de CPU al terminar la creación de la tabla,
mientras que pgAdmin marcó un 1,22% al mostrar los resultados.







