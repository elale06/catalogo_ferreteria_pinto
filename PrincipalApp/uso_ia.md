# Catálogo Ferretería Pinto - Registro de Consultas y Respuestas de IA

# Conexión a PhpMyAdmin
- Nombre de usuario: alumno26
- Nombre de Host: localhost
- Contraseña: Alumno.26#

### DATOS USUARIO (STAFF)
- Usuario: diego
- Contraseña: diego.2026
- Correo: diego@gmail.com

### DATOS SUPER USUARIO (ADMIN)
- Usuario: admin
- Contraseña: admin.2026
- Correo: admin@gmail.com

## PROMPT 1

Prompt: Necesito que mejores visualmente absolutamente TODO el proyecto con tal de que tenga aspecto de sitio web de una ferreteria real y que dicho estilo sea atractivo y comodo para el usuario. Asegúrate de que no hayan errores visuales como por ejemplo el cuadro de valor total de inventario (imagen adjunta).

Respuesta: La IA corregió errores visuales y mejoró absolutamente todas las páginas del proyecto con tal de que cada una sea atractiva y fácil de entender para el usuario.

Reflexión: Me ayudó a poder corregir errores de los cuáles no tenía idea de como mejorarlo  (como el valor total del inventario).

## PROMPT 2

Prompt: Necesito que al momento de intentar ingresar al CRUD este te pida registrar o logear con tu usuario (obviamente que debe de tener opción de logout también) para autenticación.
Además, necesito que el proyecto tenga Django Admin operativo como back office del negocio (gestión del catálogo y lectura de las consultas de clientes, con 'list_display', filtros y búsqueda). Asimismo, el proyecto necesitará API REST (Django REST Framework). Ten en cuenta que los archivos 'api_urls.py', 'api_views.py' y 'serializers.py' ya están creados, por lo que solo se les debe de ingresar códigos.

Respuesta: La IA implementó el sistema de autenticación (registro, inicio y cierre de sesión) para proteger el acceso al CRUD, configuró el panel de Django Admin con list_display, filtros y búsqueda para gestionar el catálogo y revisar consultas de clientes, y desarrolló los endpoints de la API REST utilizando Django REST Framework en los archivos api_urls.py, api_views.py y serializers.py.

Reflexión: Me permitió estructurar de forma ordenada la seguridad, la administración interna del negocio y la exposición de datos mediante API sin tener que armar todo desde cero, aprovechando los archivos base que ya tenía creados.

## PROMPT 3

Prompt: Necesito que el proyecto tenga la función de crear Admin o Staff. El Admin puede ver y editar todo, mientras que el Staff solo puede ver ciertas cosas (como por ejemplo solo ver listado de productos y páginas principales, pero no puede tener acceso al CRUD (y no debería de ver la opción en nav)).

Respuesta: La IA incorporó la distinción de roles entre Admin y Staff, habilitando control total de lectura y edición para el Admin mientras que restringe al Staff a vistas permitidas (como el catálogo y páginas principales), bloqueando el acceso al CRUD y ocultando su enlace en la barra de navegación.

Reflexión: Fue muy útil para entender cómo separar permisos según el rol del usuario y evitar que perfiles con acceso limitado vean o intenten usar funciones que no les corresponden en el sistema.

## PROMPT 4

Prompt: Al momento de inicar sesión como Staff el proyecto debería de enviarte a la página principal (http://127.0.0.1:8000/) y no a 'http://127.0.0.1:8000/categorias/acceso/', pues dicha página ahora solo muestra '403 Forbidden' y el usuario se podría confundir. Sería un buen detalle que al lado del usuario logeado aparezca un ícono correspondiente a su rol (en static/images/iconos_usuarios/). Asimismo necesito que agregues el logo oficial de la Ferretería Pinto al lado del título en el apartado 'secciones' (el menú principal).

Respuesta: La IA ajustó la redirección tras iniciar sesión como Staff hacia la página principal (http://127.0.0.1:8000/) para evitar que vieran un error '403 Forbidden', y agregó los detalles visuales solicitados (mostrar el ícono de rol junto al usuario autenticado desde static/images/iconos_usuarios/ y colocar el logo de Ferretería Pinto junto al título en el menú principal 'secciones').

Reflexión: Me ayudó a cuidar la experiencia de usuario evitando confusiones al iniciar sesión y dándole mayor identidad visual a la interfaz con detalles clave de la ferretería.

## PROMPT 5

Prompt: Necesito que incluyas API REST utilizando Django Rest Framework (API Root) aplicando permisos específicos respecto a roles. Por ejemplo, el Staff no podrá acceder a la API. Por favor, asegúrate de que no haya ningún error de syntax.

Respuesta: La API REST de DRF ahora exige ser superusuario en el API Root /api/ y en todos sus endpoints. Los usuarios anónimos y Staff quedan bloqueados; el permiso está en permissions.py, configurado globalmente en settings.py y aplicado también a los ViewSet en api_views.py.

Reflexión: Me ayudó a evitar conflictos muy serios entre códigos y además me ayudó muchísimo a re-estructurar algunas partes de los códigos (como los permisos de roles (Staff y Admin)).