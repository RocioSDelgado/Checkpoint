# Checkpoint · Biblioteca personal de videojuegos

[**Probar la demo sin registro**](https://rociosdelgado.github.io/Checkpoint/) · [Aplicación original en PHP](checkpoint/) · [Código de la demo](docs/)

Checkpoint permite recordar qué juegos tienes pendientes, cuáles estás jugando y qué te parecieron al terminarlos. Cada título se puede organizar por estado, añadir a listas personales y acompañar de una puntuación y una reseña.

## Un recorrido de un minuto

1. Entra en **Mi biblioteca** y crea una lista llamada «Para el fin de semana».
2. Abre **Explorar**, busca *Hades* y selecciona la portada del primer juego.
3. Cambia su estado a **Completados**, marca la lista nueva y escribe una reseña. Guarda los cambios.
4. Vuelve a **Mi biblioteca**. El juego aparece en tu lista y en Completados. Ya no figura en En progreso.
5. Consulta **Perfil demo** para ver el recuento por estado y la nota media. Desde ahí puedes restaurar los ejemplos iniciales.

## Decisiones de diseño

La aplicación separa dos preguntas que surgen al organizar una colección. **¿En qué punto estoy?** se responde con un estado de progreso. **¿Cómo quiero agrupar mis juegos?** se responde con listas personales. En la demo, un título puede tener un único estado y pertenecer a varias listas a la vez. La vista «Todos» lo cuenta una sola vez.

La portada permite identificar cada título de un vistazo. La búsqueda y el filtro por plataforma se pueden combinar para acotar un catálogo de **100 juegos y 24 plataformas**. La ficha reúne la sinopsis, las plataformas disponibles y los controles para organizar y valorar el juego sin abandonar la búsqueda.

## Del servidor al navegador

La aplicación original utiliza **PHP, PDO, MySQL, Bootstrap, CSS y JavaScript**. El modelo relacional vincula usuarios, videojuegos, plataformas, listas y reseñas. La tabla intermedia de juegos y plataformas permite que un mismo título aparezca en varias consolas sin duplicar la ficha.

Para mostrar el recorrido en GitHub Pages se preparó una segunda versión estática. Se recuperaron los títulos, sinopsis, relaciones con plataformas y portadas del proyecto original. La interfaz retoma la paleta azul oscuro, la tipografía y las tarjetas de la aplicación y adapta la navegación a un perfil de prueba.

| Función | Aplicación original | Demo de GitHub Pages |
| --- | --- | --- |
| Acceso | Registro, inicio de sesión y perfil | Perfil ficticio sin credenciales |
| Catálogo | Consultas a la base de datos | Datos de catálogo en JavaScript y portadas locales |
| Listas y reseñas | Registros vinculados a usuarios | Cambios guardados en el navegador mediante localStorage |
| Valoraciones | Puntuación y reseñas de usuarios | Notas del 1 al 10 y reseñas locales |
| Ejecución | Servidor PHP y MySQL | HTML, CSS y JavaScript |

La demo no utiliza las cuentas ni los avatares de la aplicación original. Los cambios se guardan en el navegador utilizado y no se sincronizan entre dispositivos. Borrar los datos del sitio elimina la colección local.

## Archivos y ejecución

- [Pantallas originales](checkpoint/pages/) y [acciones del servidor](checkpoint/actions/)
- [Interfaz de la demo](docs/index.html), [estilos](docs/estilos.css) y [lógica de interacción](docs/demo.js)
- [Catálogo de demostración](docs/catalogo.js)

Para probar la demo en local, abre `docs/index.html` o ejecuta `python -m http.server 8000 --directory docs` desde la raíz y visita http://localhost:8000/. Para publicarla, selecciona **Settings → Pages → Deploy from a branch → main → /docs**.

Las portadas y marcas de videojuegos pertenecen a sus respectivos titulares.
