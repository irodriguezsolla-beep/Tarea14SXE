
| Ayudas                                                            | Causa                         | Menciones                                                       |
|-------------------------------------------------------------------|-------------------------------|-----------------------------------------------------------------|
| Para hacer las consultas me ayude de IA cuando estuve desesperado | Errores de sintaxis           | IA                                                              |
| Para estructurar las consultas o corecciones.                     | No saber como empezar o segir | Pregunte Alan, Adrian y a mi madre (Diana) que me llamo inútil. |

### EJERCICIO 1. COPIA Y RESTAURACIÓN. captura del gestor con demo y demo_rest en la lista, y captura del recuento en las dos bases. Las copias no se suben al repositorio.

Captura del gestor con demo y demo_rest en la lista:
![captura del gestor con demo y demo_rest .png](Fotos/captura%20del%20gestor%20con%20demo%20y%20demo_rest%20.png)

Captura del recuento

![RecuentoDemo.png](Fotos/RecuentoDemo.png)

![RecuentoDemo_rest.png](Fotos/RecuentoDemo_rest.png)


### EJERCICIO 2. CONSULTAS. Las capturas de la ejecución en pgadmin donde se vea la consulta y el resultado de la misma, además de cada consulta y de la vista. La captura de la lista agrupada de Odoo junto al resultado de C2. Nombra tres tablas con las que se relaciona account_move (míralo en la pestaña SQL de la tabla en pgAdmin) e indica qué columna enlaza una persona con su empresa.


Consulta 1

![Consulta1.png](Fotos/Consulta1.png)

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




