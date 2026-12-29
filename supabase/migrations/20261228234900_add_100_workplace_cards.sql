insert into public.cards (
  id, deck_id, term, meaning_es, meaning_en, example_en, example_es
)
values
  (
    '40000000-0000-4000-8000-000000000001',
    '00000000-0000-4000-8000-000000000001',
    'stash',
    'Guardar temporalmente cambios locales sin confirmarlos.',
    'To temporarily save local changes without committing them.',
    'Stash your uncommitted changes before switching branches.',
    'Guardá temporalmente tus cambios sin confirmar antes de cambiar de rama.'
  ),
  (
    '40000000-0000-4000-8000-000000000002',
    '00000000-0000-4000-8000-000000000001',
    'cherry-pick',
    'Aplicar en una rama un commit específico de otra rama.',
    'To apply a specific commit from another branch.',
    'Cherry-pick the hotfix commit onto the release branch.',
    'Aplicá el commit de corrección urgente a la rama de publicación.'
  ),
  (
    '40000000-0000-4000-8000-000000000003',
    '00000000-0000-4000-8000-000000000001',
    'rebase',
    'Reaplicar commits sobre otra base para actualizar el historial de una rama.',
    'To replay commits onto a new base and update a branch history.',
    'Rebase your feature branch on the latest main before requesting review.',
    'Reaplicá tus commits sobre la última versión de main antes de solicitar una revisión.'
  ),
  (
    '40000000-0000-4000-8000-000000000004',
    '00000000-0000-4000-8000-000000000001',
    'diff',
    'Diferencia: comparación que muestra los cambios entre archivos o versiones.',
    'A comparison that shows changes between files or versions.',
    'Review the diff and remove the debug print before opening the pull request.',
    'Revisá las diferencias y quitá el mensaje de depuración antes de abrir la solicitud de integración.'
  ),
  (
    '40000000-0000-4000-8000-000000000005',
    '00000000-0000-4000-8000-000000000001',
    'fetch',
    'Obtener cambios remotos sin integrarlos en la rama actual.',
    'To retrieve remote changes without merging them into the current branch.',
    'Fetch origin before comparing your branch with main.',
    'Obtené los cambios de origin antes de comparar tu rama con main.'
  ),
  (
    '40000000-0000-4000-8000-000000000006',
    '00000000-0000-4000-8000-000000000001',
    'push',
    'Enviar commits locales a un repositorio remoto.',
    'To send local commits to a remote repository.',
    'Push the fix to your fork and open a pull request.',
    'Enviá la corrección a tu bifurcación y abrí una solicitud de integración.'
  ),
  (
    '40000000-0000-4000-8000-000000000007',
    '00000000-0000-4000-8000-000000000001',
    'tag',
    'Etiqueta: referencia con nombre que marca un commit, normalmente una versión.',
    'A named reference to a commit, often used to mark a release.',
    'Tag the release as v2.4.0 after the deployment succeeds.',
    'Etiquetá la versión como v2.4.0 cuando termine correctamente el despliegue.'
  ),
  (
    '40000000-0000-4000-8000-000000000008',
    '00000000-0000-4000-8000-000000000001',
    'squash',
    'Combinar varios commits en uno solo.',
    'To combine multiple commits into a single commit.',
    'Squash the cleanup commits to keep the history focused.',
    'Combiná los commits de limpieza para mantener el historial claro.'
  ),
  (
    '40000000-0000-4000-8000-000000000009',
    '00000000-0000-4000-8000-000000000001',
    'revert',
    'Crear un commit que deshace los cambios de otro commit.',
    'To create a commit that undoes the changes from another commit.',
    'Revert the last commit because it broke the migration.',
    'Revertí el último commit porque rompió la migración.'
  ),
  (
    '40000000-0000-4000-8000-000000000010',
    '00000000-0000-4000-8000-000000000001',
    'commit message',
    'Mensaje que resume el propósito de los cambios de un commit.',
    'A message that summarizes the purpose of a commit.',
    'Use a descriptive commit message that explains why the change was made.',
    'Usá un mensaje de commit descriptivo que explique por qué se hizo el cambio.'
  ),
  (
    '40000000-0000-4000-8000-000000000011',
    '20000000-0000-4000-8000-000000000001',
    'stack overflow',
    'Desbordamiento de pila: error causado por demasiadas llamadas anidadas.',
    'An error caused by too many nested function calls.',
    'RangeError: Maximum call stack size exceeded in the recursive parser.',
    'RangeError: se superó el tamaño máximo de la pila de llamadas en el analizador recursivo.'
  ),
  (
    '40000000-0000-4000-8000-000000000012',
    '20000000-0000-4000-8000-000000000001',
    'unhandled exception',
    'Excepción no controlada: error que no fue capturado por el programa.',
    'An exception that was not caught by the program.',
    'Unhandled exception: the worker stopped before saving the job result.',
    'Excepción no controlada: el proceso se detuvo antes de guardar el resultado de la tarea.'
  ),
  (
    '40000000-0000-4000-8000-000000000013',
    '20000000-0000-4000-8000-000000000001',
    'error message',
    'Mensaje que describe un error y, a veces, indica cómo resolverlo.',
    'A message that describes an error and may explain how to fix it.',
    'The error message should include the invalid field name.',
    'El mensaje de error debería incluir el nombre del campo inválido.'
  ),
  (
    '40000000-0000-4000-8000-000000000014',
    '20000000-0000-4000-8000-000000000001',
    'failing request',
    'Solicitud que produce un error o no obtiene el resultado esperado.',
    'A request that returns an error or an unexpected result.',
    'The failing request returns 503 only when the cache is cold.',
    'La solicitud fallida devuelve 503 solo cuando la caché está vacía.'
  ),
  (
    '40000000-0000-4000-8000-000000000015',
    '20000000-0000-4000-8000-000000000001',
    'reproduction steps',
    'Pasos necesarios para volver a provocar un error.',
    'The steps needed to trigger a bug again.',
    'Add the reproduction steps and browser version to the issue.',
    'Agregá los pasos para reproducir el error y la versión del navegador al reporte.'
  ),
  (
    '40000000-0000-4000-8000-000000000016',
    '20000000-0000-4000-8000-000000000001',
    'debug log',
    'Registro detallado que ayuda a investigar el comportamiento de un programa.',
    'A detailed log that helps investigate program behavior.',
    'The debug log shows that the retry runs before the token refresh.',
    'El registro de depuración muestra que el reintento ocurre antes de renovar el token.'
  ),
  (
    '40000000-0000-4000-8000-000000000017',
    '20000000-0000-4000-8000-000000000001',
    'memory leak',
    'Fuga de memoria: memoria que un programa reserva y no libera cuando deja de necesitarla.',
    'Memory a program allocates but does not release when it is no longer needed.',
    'The memory leak causes the worker process to grow after each batch.',
    'La fuga de memoria hace que el proceso aumente después de cada lote.'
  ),
  (
    '40000000-0000-4000-8000-000000000018',
    '20000000-0000-4000-8000-000000000001',
    'fallback behavior',
    'Comportamiento alternativo que se usa cuando falla la opción principal.',
    'The alternative behavior used when the primary option fails.',
    'Document the fallback behavior when the search service is unavailable.',
    'Documentá el comportamiento alternativo cuando el servicio de búsqueda no está disponible.'
  ),
  (
    '40000000-0000-4000-8000-000000000019',
    '20000000-0000-4000-8000-000000000001',
    'root-cause analysis',
    'Análisis sistemático para encontrar la causa fundamental de un incidente.',
    'A systematic investigation to find the underlying cause of an incident.',
    'The root-cause analysis found a stale connection in the pool.',
    'El análisis de causa raíz encontró una conexión obsoleta en el grupo.'
  ),
  (
    '40000000-0000-4000-8000-000000000020',
    '20000000-0000-4000-8000-000000000001',
    'incident report',
    'Informe que registra el impacto, la causa y la respuesta ante un incidente.',
    'A record of an incident impact, cause, and response.',
    'The incident report lists the affected services and recovery time.',
    'El informe del incidente enumera los servicios afectados y el tiempo de recuperación.'
  ),
  (
    '40000000-0000-4000-8000-000000000021',
    '20000000-0000-4000-8000-000000000002',
    'syntax',
    'Reglas que determinan cómo se escribe código válido en un lenguaje.',
    'The rules that determine how valid code is written in a language.',
    'The parser rejects this syntax because the closing bracket is missing.',
    'El analizador rechaza esta sintaxis porque falta el corchete de cierre.'
  ),
  (
    '40000000-0000-4000-8000-000000000022',
    '20000000-0000-4000-8000-000000000002',
    'type',
    'Tipo: categoría que define qué valores puede tener un dato y qué operaciones admite.',
    'A category that defines the values a piece of data can hold and the operations it supports.',
    'Change the return type to Promise<User> because this function is asynchronous.',
    'Cambiá el tipo de retorno a Promise<User> porque esta función es asíncrona.'
  ),
  (
    '40000000-0000-4000-8000-000000000023',
    '20000000-0000-4000-8000-000000000002',
    'interface',
    'Interfaz: definición de la estructura que un objeto debe cumplir.',
    'A definition of the structure an object must follow.',
    'Add the optional field to the interface before updating the form.',
    'Agregá el campo opcional a la interfaz antes de actualizar el formulario.'
  ),
  (
    '40000000-0000-4000-8000-000000000024',
    '20000000-0000-4000-8000-000000000002',
    'class',
    'Clase: definición que agrupa datos y comportamiento para crear objetos.',
    'A definition that groups data and behavior for creating objects.',
    'The service class owns the retry policy and the API client.',
    'La clase del servicio contiene la política de reintentos y el cliente de la API.'
  ),
  (
    '40000000-0000-4000-8000-000000000025',
    '20000000-0000-4000-8000-000000000002',
    'object',
    'Objeto: valor que agrupa propiedades y, en algunos lenguajes, métodos.',
    'A value that groups properties and, in some languages, methods.',
    'Return an object with the account ID and creation timestamp.',
    'Devolvé un objeto con el ID de la cuenta y la fecha de creación.'
  ),
  (
    '40000000-0000-4000-8000-000000000026',
    '20000000-0000-4000-8000-000000000002',
    'method',
    'Método: función asociada a un objeto o una clase.',
    'A function associated with an object or a class.',
    'Call the save method only after the user confirms the changes.',
    'Llamá al método save solo después de que el usuario confirme los cambios.'
  ),
  (
    '40000000-0000-4000-8000-000000000027',
    '20000000-0000-4000-8000-000000000002',
    'argument',
    'Argumento: valor concreto que se pasa a un parámetro al llamar una función.',
    'A value supplied to a parameter when a function is called.',
    'Pass the account ID as the first argument to the helper.',
    'Pasá el ID de la cuenta como primer argumento de la función auxiliar.'
  ),
  (
    '40000000-0000-4000-8000-000000000028',
    '20000000-0000-4000-8000-000000000002',
    'array',
    'Arreglo: colección ordenada de elementos que se accede por posición.',
    'An ordered collection of elements accessed by position.',
    'The response contains an array of matching records.',
    'La respuesta contiene un arreglo de registros coincidentes.'
  ),
  (
    '40000000-0000-4000-8000-000000000029',
    '20000000-0000-4000-8000-000000000002',
    'async function',
    'Función asíncrona: función que puede esperar operaciones sin bloquear el hilo principal.',
    'A function that can await operations without blocking the main thread.',
    'Make this an async function so it can await the database query.',
    'Convertí esto en una función asíncrona para poder esperar la consulta a la base de datos.'
  ),
  (
    '40000000-0000-4000-8000-000000000030',
    '20000000-0000-4000-8000-000000000002',
    'callback',
    'Función que se pasa a otra función para ejecutarse más adelante.',
    'A function passed to another function to be run later.',
    'The callback runs after the file upload has completed.',
    'La función de retorno se ejecuta cuando termina la carga del archivo.'
  ),
  (
    '40000000-0000-4000-8000-000000000031',
    '20000000-0000-4000-8000-000000000003',
    'schema',
    'Esquema: definición de las tablas, columnas, relaciones y reglas de una base de datos.',
    'A definition of database structure, including tables, columns, relationships, and rules.',
    'Update the schema before deploying the code that reads the new column.',
    'Actualizá el esquema antes de desplegar el código que lee la nueva columna.'
  ),
  (
    '40000000-0000-4000-8000-000000000032',
    '20000000-0000-4000-8000-000000000003',
    'column',
    'Columna: conjunto de valores de un mismo atributo en una tabla.',
    'A set of values for the same attribute in a table.',
    'The email column must be unique for every account.',
    'La columna email debe ser única para cada cuenta.'
  ),
  (
    '40000000-0000-4000-8000-000000000033',
    '20000000-0000-4000-8000-000000000003',
    'row',
    'Fila: conjunto de valores que representa un registro de una tabla.',
    'A set of values that represents one record in a table.',
    'The query returned one row for each matching user.',
    'La consulta devolvió una fila por cada usuario coincidente.'
  ),
  (
    '40000000-0000-4000-8000-000000000034',
    '20000000-0000-4000-8000-000000000003',
    'constraint',
    'Restricción: regla que la base de datos aplica para mantener datos válidos.',
    'A rule enforced by a database to keep data valid.',
    'The constraint prevents orders from referencing a missing customer.',
    'La restricción impide que los pedidos hagan referencia a un cliente inexistente.'
  ),
  (
    '40000000-0000-4000-8000-000000000035',
    '20000000-0000-4000-8000-000000000003',
    'unique constraint',
    'Restricción de unicidad: regla que impide repetir valores en una columna o combinación.',
    'A rule that prevents duplicate values in a column or combination of columns.',
    'Add a unique constraint on user_id and card_id.',
    'Agregá una restricción de unicidad sobre user_id y card_id.'
  ),
  (
    '40000000-0000-4000-8000-000000000036',
    '20000000-0000-4000-8000-000000000003',
    'join',
    'Unión: operación que combina filas relacionadas de dos o más tablas.',
    'An operation that combines related rows from two or more tables.',
    'Join orders with customers to include the account name.',
    'Uní orders con customers para incluir el nombre de la cuenta.'
  ),
  (
    '40000000-0000-4000-8000-000000000037',
    '20000000-0000-4000-8000-000000000003',
    'aggregate',
    'Agregado: resultado calculado a partir de varios valores, como una suma o un conteo.',
    'A value calculated from multiple values, such as a sum or count.',
    'Use an aggregate to count failed jobs by status.',
    'Usá un agregado para contar las tareas fallidas por estado.'
  ),
  (
    '40000000-0000-4000-8000-000000000038',
    '20000000-0000-4000-8000-000000000003',
    'upsert',
    'Operación que inserta una fila nueva o actualiza la existente si hay conflicto.',
    'An operation that inserts a row or updates the existing row on conflict.',
    'Use an upsert so each user has only one settings row.',
    'Usá un upsert para que cada usuario tenga una sola fila de configuración.'
  ),
  (
    '40000000-0000-4000-8000-000000000039',
    '20000000-0000-4000-8000-000000000003',
    'query',
    'Consulta: instrucción que solicita o modifica datos en una base de datos.',
    'An instruction that retrieves or changes data in a database.',
    'This query filters archived records before sorting the results.',
    'Esta consulta filtra los registros archivados antes de ordenar los resultados.'
  ),
  (
    '40000000-0000-4000-8000-000000000040',
    '20000000-0000-4000-8000-000000000003',
    'data type',
    'Tipo de dato: clase de valor que una columna o variable puede almacenar.',
    'The kind of value a column or variable can store.',
    'Use a date data type instead of storing timestamps as text.',
    'Usá un tipo de dato de fecha en lugar de guardar las fechas como texto.'
  ),
  (
    '40000000-0000-4000-8000-000000000041',
    '20000000-0000-4000-8000-000000000004',
    'subnet',
    'Subred: división lógica de una red IP.',
    'A logical subdivision of an IP network.',
    'Place the database subnet in a private network range.',
    'Ubicá la subred de la base de datos en un rango de red privado.'
  ),
  (
    '40000000-0000-4000-8000-000000000042',
    '20000000-0000-4000-8000-000000000004',
    'gateway',
    'Puerta de enlace: dispositivo o servicio que conecta una red con otra.',
    'A device or service that connects one network to another.',
    'The gateway routes outbound traffic from the application subnet.',
    'La puerta de enlace enruta el tráfico saliente de la subred de la aplicación.'
  ),
  (
    '40000000-0000-4000-8000-000000000043',
    '20000000-0000-4000-8000-000000000004',
    'router',
    'Enrutador: dispositivo que dirige paquetes entre redes.',
    'A device that directs packets between networks.',
    'The router sends traffic to the office VPN.',
    'El enrutador envía el tráfico a la VPN de la oficina.'
  ),
  (
    '40000000-0000-4000-8000-000000000044',
    '20000000-0000-4000-8000-000000000004',
    'switch',
    'Conmutador: dispositivo que conecta equipos dentro de una red local.',
    'A device that connects devices within a local network.',
    'Connect the build server to the switch in the server room.',
    'Conectá el servidor de compilación al conmutador de la sala de servidores.'
  ),
  (
    '40000000-0000-4000-8000-000000000045',
    '20000000-0000-4000-8000-000000000004',
    'traceroute',
    'Herramienta que muestra los saltos de red que sigue una conexión.',
    'A tool that shows the network hops taken by a connection.',
    'Run traceroute to find where the request path stops.',
    'Ejecutá traceroute para encontrar dónde se detiene la ruta de la solicitud.'
  ),
  (
    '40000000-0000-4000-8000-000000000046',
    '20000000-0000-4000-8000-000000000004',
    'network interface',
    'Interfaz de red: componente que permite a un equipo conectarse a una red.',
    'A component that allows a device to connect to a network.',
    'The container cannot reach the service through its network interface.',
    'El contenedor no puede acceder al servicio a través de su interfaz de red.'
  ),
  (
    '40000000-0000-4000-8000-000000000047',
    '20000000-0000-4000-8000-000000000004',
    'DHCP',
    'Protocolo que asigna automáticamente direcciones IP y otros datos de red.',
    'A protocol that automatically assigns IP addresses and other network settings.',
    'DHCP assigned a new address after the test machine restarted.',
    'DHCP asignó una dirección nueva después de reiniciar la máquina de prueba.'
  ),
  (
    '40000000-0000-4000-8000-000000000048',
    '20000000-0000-4000-8000-000000000004',
    'NAT',
    'Traducción de direcciones de red: técnica que traduce direcciones IP entre redes.',
    'A technique that translates IP addresses between networks.',
    'NAT lets the private subnet reach the external package registry.',
    'NAT permite que la subred privada acceda al registro externo de paquetes.'
  ),
  (
    '40000000-0000-4000-8000-000000000049',
    '20000000-0000-4000-8000-000000000004',
    'TLS certificate',
    'Certificado que identifica un servidor y ayuda a establecer una conexión TLS segura.',
    'A certificate that identifies a server and helps establish a secure TLS connection.',
    'The TLS certificate expires next week; renew it before the release.',
    'El certificado TLS vence la semana que viene; renovalo antes de la publicación.'
  ),
  (
    '40000000-0000-4000-8000-000000000050',
    '20000000-0000-4000-8000-000000000004',
    'MTU',
    'Unidad máxima de transmisión: tamaño máximo de un paquete de red en una conexión.',
    'The maximum size of a network packet on a connection.',
    'Lower the MTU because large packets fail across the tunnel.',
    'Reducí la MTU porque los paquetes grandes fallan a través del túnel.'
  ),
  (
    '40000000-0000-4000-8000-000000000051',
    '20000000-0000-4000-8000-000000000005',
    'REST API',
    'API que expone recursos mediante rutas y métodos HTTP.',
    'An API that exposes resources through paths and HTTP methods.',
    'The REST API returns a user resource from GET /v2/users/42.',
    'La API REST devuelve un recurso de usuario desde GET /v2/users/42.'
  ),
  (
    '40000000-0000-4000-8000-000000000052',
    '20000000-0000-4000-8000-000000000005',
    'GraphQL',
    'Lenguaje de consulta para solicitar campos específicos de una API.',
    'A query language for requesting specific fields from an API.',
    'Use GraphQL when the dashboard needs fields from several related resources.',
    'Usá GraphQL cuando el panel necesite campos de varios recursos relacionados.'
  ),
  (
    '40000000-0000-4000-8000-000000000053',
    '20000000-0000-4000-8000-000000000005',
    'HTTP method',
    'Método HTTP: verbo que indica la operación que se solicita sobre un recurso.',
    'A verb that indicates the requested operation on a resource.',
    'Use the PATCH HTTP method to update only the changed fields.',
    'Usá el método HTTP PATCH para actualizar solo los campos modificados.'
  ),
  (
    '40000000-0000-4000-8000-000000000054',
    '20000000-0000-4000-8000-000000000005',
    'request header',
    'Encabezado de solicitud: metadato que el cliente envía junto con una solicitud.',
    'Metadata a client sends along with a request.',
    'Add the request ID as a request header for easier tracing.',
    'Agregá el ID de solicitud como encabezado para facilitar el seguimiento.'
  ),
  (
    '40000000-0000-4000-8000-000000000055',
    '20000000-0000-4000-8000-000000000005',
    'path parameter',
    'Parámetro de ruta: valor variable incluido en la ruta de un endpoint.',
    'A variable value included in an endpoint path.',
    'The path parameter identifies which project should be archived.',
    'El parámetro de ruta identifica qué proyecto se debe archivar.'
  ),
  (
    '40000000-0000-4000-8000-000000000056',
    '20000000-0000-4000-8000-000000000005',
    'query parameter',
    'Parámetro de consulta: valor enviado en la URL después del signo de interrogación.',
    'A value sent in a URL after the question mark.',
    'Set the page size with the limit query parameter.',
    'Configurá el tamaño de página con el parámetro de consulta limit.'
  ),
  (
    '40000000-0000-4000-8000-000000000057',
    '20000000-0000-4000-8000-000000000005',
    'response body',
    'Cuerpo de respuesta: contenido principal que devuelve un servidor.',
    'The main content returned by a server.',
    'The response body contains the validation errors as JSON.',
    'El cuerpo de respuesta contiene los errores de validación en formato JSON.'
  ),
  (
    '40000000-0000-4000-8000-000000000058',
    '20000000-0000-4000-8000-000000000005',
    'bearer token',
    'Token de acceso que se envía en el encabezado Authorization como Bearer.',
    'An access token sent in the Authorization header using the Bearer scheme.',
    'Send the bearer token in the Authorization header, not in the URL.',
    'Enviá el token de acceso en el encabezado Authorization, no en la URL.'
  ),
  (
    '40000000-0000-4000-8000-000000000059',
    '20000000-0000-4000-8000-000000000005',
    'idempotency key',
    'Clave que permite reconocer reintentos de una misma operación y evitar duplicados.',
    'A key used to recognize retries of the same operation and prevent duplicates.',
    'Reuse the idempotency key when retrying a payment request.',
    'Reutilizá la clave de idempotencia al reintentar una solicitud de pago.'
  ),
  (
    '40000000-0000-4000-8000-000000000060',
    '20000000-0000-4000-8000-000000000005',
    'API version',
    'Versión de API: versión identificada de una interfaz que puede tener contratos distintos.',
    'An identified version of an interface that may have a different contract.',
    'Keep the API version in the URL until all clients have migrated.',
    'Mantené la versión de la API en la URL hasta que migren todos los clientes.'
  ),
  (
    '40000000-0000-4000-8000-000000000061',
    '20000000-0000-4000-8000-000000000006',
    'test case',
    'Caso de prueba: conjunto de condiciones y pasos para verificar un comportamiento.',
    'A set of conditions and steps used to verify behavior.',
    'Add a test case for a user with no active projects.',
    'Agregá un caso de prueba para un usuario sin proyectos activos.'
  ),
  (
    '40000000-0000-4000-8000-000000000062',
    '20000000-0000-4000-8000-000000000006',
    'test double',
    'Sustituto de prueba que reemplaza una dependencia real durante un test.',
    'A test substitute that replaces a real dependency during a test.',
    'Use a test double so the job test does not call the payment provider.',
    'Usá un sustituto de prueba para que el test de la tarea no llame al proveedor de pagos.'
  ),
  (
    '40000000-0000-4000-8000-000000000063',
    '20000000-0000-4000-8000-000000000006',
    'setup',
    'Preparación que configura el estado necesario antes de una prueba.',
    'The preparation that configures the required state before a test.',
    'The setup creates a temporary account for each test.',
    'La preparación crea una cuenta temporal para cada prueba.'
  ),
  (
    '40000000-0000-4000-8000-000000000064',
    '20000000-0000-4000-8000-000000000006',
    'teardown',
    'Limpieza que libera recursos o restaura el estado después de una prueba.',
    'Cleanup that releases resources or restores state after a test.',
    'The teardown removes the temporary files even when the test fails.',
    'La limpieza elimina los archivos temporales incluso si falla la prueba.'
  ),
  (
    '40000000-0000-4000-8000-000000000065',
    '20000000-0000-4000-8000-000000000006',
    'test runner',
    'Herramienta que descubre y ejecuta pruebas e informa sus resultados.',
    'A tool that discovers and runs tests and reports their results.',
    'The test runner stopped after the browser process exited unexpectedly.',
    'El ejecutor de pruebas se detuvo cuando el proceso del navegador terminó inesperadamente.'
  ),
  (
    '40000000-0000-4000-8000-000000000066',
    '20000000-0000-4000-8000-000000000006',
    'snapshot test',
    'Prueba que compara una salida actual con una captura guardada anteriormente.',
    'A test that compares current output with a previously saved snapshot.',
    'Update the snapshot test after reviewing the intentional layout change.',
    'Actualizá la prueba de captura después de revisar el cambio intencional de diseño.'
  ),
  (
    '40000000-0000-4000-8000-000000000067',
    '20000000-0000-4000-8000-000000000006',
    'boundary case',
    'Caso límite: entrada ubicada en el extremo de un rango válido.',
    'An input at the edge of a valid range.',
    'The boundary case with a zero page size should return a validation error.',
    'El caso límite con tamaño de página cero debería devolver un error de validación.'
  ),
  (
    '40000000-0000-4000-8000-000000000068',
    '20000000-0000-4000-8000-000000000006',
    'smoke test',
    'Prueba rápida que confirma que las funciones principales siguen operativas.',
    'A quick test that confirms the main features are still working.',
    'Run a smoke test against the staging login before the release.',
    'Ejecutá una prueba rápida del inicio de sesión en staging antes de publicar.'
  ),
  (
    '40000000-0000-4000-8000-000000000069',
    '20000000-0000-4000-8000-000000000006',
    'contract test',
    'Prueba que verifica que dos servicios respeten el contrato de comunicación acordado.',
    'A test that checks whether two services follow their agreed communication contract.',
    'The contract test caught a renamed field before the client deployment.',
    'La prueba de contrato detectó un campo renombrado antes del despliegue del cliente.'
  ),
  (
    '40000000-0000-4000-8000-000000000070',
    '20000000-0000-4000-8000-000000000006',
    'mutation testing',
    'Técnica que modifica código deliberadamente para comprobar si las pruebas detectan el cambio.',
    'A technique that deliberately changes code to check whether tests detect it.',
    'Mutation testing found that no test fails when this condition is removed.',
    'Las pruebas de mutación encontraron que ningún test falla si se elimina esta condición.'
  ),
  (
    '40000000-0000-4000-8000-000000000071',
    '20000000-0000-4000-8000-000000000007',
    'orchestration',
    'Orquestación: coordinación automática del despliegue y ciclo de vida de servicios.',
    'The automated coordination of service deployment and lifecycle.',
    'Orchestration restarted the unhealthy worker and rescheduled its job.',
    'La orquestación reinició el proceso en mal estado y reprogramó su tarea.'
  ),
  (
    '40000000-0000-4000-8000-000000000072',
    '20000000-0000-4000-8000-000000000007',
    'Kubernetes',
    'Plataforma para desplegar y administrar aplicaciones en contenedores.',
    'A platform for deploying and managing containerized applications.',
    'Kubernetes rolled out the new image after the readiness checks passed.',
    'Kubernetes desplegó la nueva imagen después de que pasaron las comprobaciones de disponibilidad.'
  ),
  (
    '40000000-0000-4000-8000-000000000073',
    '20000000-0000-4000-8000-000000000007',
    'pod',
    'Unidad desplegable de Kubernetes que agrupa uno o más contenedores relacionados.',
    'A deployable Kubernetes unit that groups one or more related containers.',
    'The pod restarted three times because its health check kept failing.',
    'El pod se reinició tres veces porque su comprobación de estado seguía fallando.'
  ),
  (
    '40000000-0000-4000-8000-000000000074',
    '20000000-0000-4000-8000-000000000007',
    'cluster',
    'Conjunto de máquinas que trabajan juntas para ejecutar servicios.',
    'A group of machines that work together to run services.',
    'Deploy the worker to the staging cluster before production.',
    'Desplegá el proceso en el clúster de staging antes de producción.'
  ),
  (
    '40000000-0000-4000-8000-000000000075',
    '20000000-0000-4000-8000-000000000007',
    'load balancer',
    'Balanceador de carga: componente que distribuye solicitudes entre varios servidores.',
    'A component that distributes requests across multiple servers.',
    'The load balancer routes traffic away from the instance during maintenance.',
    'El balanceador de carga desvía el tráfico de la instancia durante el mantenimiento.'
  ),
  (
    '40000000-0000-4000-8000-000000000076',
    '20000000-0000-4000-8000-000000000007',
    'autoscaling',
    'Ajuste automático de la cantidad de instancias según la demanda.',
    'The automatic adjustment of the number of instances based on demand.',
    'Autoscaling added two workers when the queue length increased.',
    'El ajuste automático agregó dos procesos cuando aumentó la longitud de la cola.'
  ),
  (
    '40000000-0000-4000-8000-000000000077',
    '20000000-0000-4000-8000-000000000007',
    'deployment',
    'Despliegue: publicación de una versión de software en un entorno.',
    'The release of a software version to an environment.',
    'The deployment is paused until the database backup completes.',
    'El despliegue está pausado hasta que termine la copia de seguridad de la base de datos.'
  ),
  (
    '40000000-0000-4000-8000-000000000078',
    '20000000-0000-4000-8000-000000000007',
    'staging environment',
    'Entorno de preproducción usado para verificar cambios antes de producción.',
    'An environment used to verify changes before production.',
    'The staging environment uses a separate payment sandbox.',
    'El entorno de preproducción usa un entorno de prueba de pagos separado.'
  ),
  (
    '40000000-0000-4000-8000-000000000079',
    '20000000-0000-4000-8000-000000000007',
    'production incident',
    'Incidente que afecta el funcionamiento o la disponibilidad del sistema en producción.',
    'An incident that affects system operation or availability in production.',
    'The on-call engineer posted an update during the production incident.',
    'La persona de guardia publicó una actualización durante el incidente en producción.'
  ),
  (
    '40000000-0000-4000-8000-000000000080',
    '20000000-0000-4000-8000-000000000007',
    'observability',
    'Capacidad de inferir el estado interno de un sistema a partir de sus señales.',
    'The ability to infer internal system state from outputs such as logs and metrics.',
    'Observability helped the team trace the slow request across services.',
    'La observabilidad ayudó al equipo a seguir la solicitud lenta entre servicios.'
  ),
  (
    '40000000-0000-4000-8000-000000000081',
    '20000000-0000-4000-8000-000000000008',
    'access control',
    'Control de acceso: reglas que determinan quién puede usar un recurso y qué puede hacer.',
    'Rules that determine who can use a resource and what they can do.',
    'Access control prevents viewers from changing billing settings.',
    'El control de acceso impide que quienes solo tienen permiso de lectura cambien la configuración de facturación.'
  ),
  (
    '40000000-0000-4000-8000-000000000082',
    '20000000-0000-4000-8000-000000000008',
    'audit log',
    'Registro de auditoría: historial de acciones importantes realizadas en un sistema.',
    'A history of important actions performed in a system.',
    'The audit log records who changed the production access policy.',
    'El registro de auditoría guarda quién cambió la política de acceso a producción.'
  ),
  (
    '40000000-0000-4000-8000-000000000083',
    '20000000-0000-4000-8000-000000000008',
    'certificate',
    'Certificado digital que permite verificar una identidad o una clave pública.',
    'A digital document used to verify an identity or public key.',
    'The certificate hostname does not match the API domain.',
    'El nombre de host del certificado no coincide con el dominio de la API.'
  ),
  (
    '40000000-0000-4000-8000-000000000084',
    '20000000-0000-4000-8000-000000000008',
    'public key',
    'Clave criptográfica que puede compartirse y se usa en sistemas de clave pública y privada.',
    'A cryptographic key that can be shared in a public and private key system.',
    'Verify the signature with the service public key.',
    'Verificá la firma con la clave pública del servicio.'
  ),
  (
    '40000000-0000-4000-8000-000000000085',
    '20000000-0000-4000-8000-000000000008',
    'private key',
    'Clave criptográfica confidencial que debe protegerse y no compartirse.',
    'A confidential cryptographic key that must be protected and not shared.',
    'Never include the private key in the application repository.',
    'Nunca incluyas la clave privada en el repositorio de la aplicación.'
  ),
  (
    '40000000-0000-4000-8000-000000000086',
    '20000000-0000-4000-8000-000000000008',
    'session expiration',
    'Vencimiento de sesión: momento en que una sesión deja de ser válida.',
    'The time when a session stops being valid.',
    'Show a sign-in prompt after session expiration.',
    'Mostrá una invitación a iniciar sesión después del vencimiento de la sesión.'
  ),
  (
    '40000000-0000-4000-8000-000000000087',
    '20000000-0000-4000-8000-000000000008',
    'CSRF',
    'Falsificación de solicitud entre sitios: ataque que induce al navegador a enviar una acción no deseada.',
    'An attack that tricks a browser into sending an unwanted action.',
    'The CSRF check rejected the request because its origin did not match.',
    'La comprobación CSRF rechazó la solicitud porque su origen no coincidía.'
  ),
  (
    '40000000-0000-4000-8000-000000000088',
    '20000000-0000-4000-8000-000000000008',
    'input validation',
    'Validación de entrada: comprobación de que los datos recibidos sean válidos y seguros.',
    'The check that incoming data is valid and safe.',
    'Input validation rejected the malformed project ID.',
    'La validación de entrada rechazó el ID de proyecto mal formado.'
  ),
  (
    '40000000-0000-4000-8000-000000000089',
    '20000000-0000-4000-8000-000000000008',
    'data breach',
    'Filtración de datos: acceso o divulgación no autorizados de información.',
    'Unauthorized access to or disclosure of information.',
    'Rotate affected credentials after confirming the data breach.',
    'Rotá las credenciales afectadas después de confirmar la filtración de datos.'
  ),
  (
    '40000000-0000-4000-8000-000000000090',
    '20000000-0000-4000-8000-000000000008',
    'dependency vulnerability',
    'Debilidad de seguridad presente en una biblioteca o paquete del que depende el proyecto.',
    'A security weakness in a library or package the project depends on.',
    'The scanner found a dependency vulnerability in the image parser.',
    'El escáner encontró una vulnerabilidad en una dependencia del analizador de imágenes.'
  ),
  (
    '40000000-0000-4000-8000-000000000091',
    '20000000-0000-4000-8000-000000000009',
    'task estimate',
    'Estimación de tarea: aproximación del esfuerzo necesario para completar un trabajo.',
    'An approximation of the effort needed to complete a task.',
    'Add a task estimate before the sprint commitment meeting.',
    'Agregá una estimación de tarea antes de la reunión de compromiso del sprint.'
  ),
  (
    '40000000-0000-4000-8000-000000000092',
    '20000000-0000-4000-8000-000000000009',
    'stakeholder',
    'Parte interesada: persona o grupo afectado por un producto o proyecto.',
    'A person or group affected by a product or project.',
    'The stakeholder asked for a short demo before approving the workflow.',
    'La parte interesada pidió una demostración breve antes de aprobar el flujo de trabajo.'
  ),
  (
    '40000000-0000-4000-8000-000000000093',
    '20000000-0000-4000-8000-000000000009',
    'assignee',
    'Persona asignada: integrante responsable de trabajar en una tarea.',
    'The team member responsible for working on a task.',
    'Set an assignee so the support ticket has a clear owner.',
    'Asigná una persona responsable para que el ticket de soporte tenga un dueño claro.'
  ),
  (
    '40000000-0000-4000-8000-000000000094',
    '20000000-0000-4000-8000-000000000009',
    'sprint goal',
    'Objetivo del sprint: resultado principal que el equipo busca alcanzar durante el sprint.',
    'The main outcome a team aims to achieve during a sprint.',
    'The sprint goal is to reduce signup failures by half.',
    'El objetivo del sprint es reducir a la mitad los errores de registro.'
  ),
  (
    '40000000-0000-4000-8000-000000000095',
    '20000000-0000-4000-8000-000000000009',
    'work in progress',
    'Trabajo en curso: tareas que ya comenzaron y todavía no están terminadas.',
    'Tasks that have started but are not yet complete.',
    'Limit work in progress so the team can finish reviews sooner.',
    'Limitá el trabajo en curso para que el equipo termine las revisiones antes.'
  ),
  (
    '40000000-0000-4000-8000-000000000096',
    '20000000-0000-4000-8000-000000000009',
    'scope',
    'Alcance: límites y trabajo incluido en una tarea o proyecto.',
    'The boundaries and work included in a task or project.',
    'Keep the scope small enough to ship the change this week.',
    'Mantené el alcance lo bastante acotado como para publicar el cambio esta semana.'
  ),
  (
    '40000000-0000-4000-8000-000000000097',
    '20000000-0000-4000-8000-000000000009',
    'handoff',
    'Traspaso: transferencia de contexto o responsabilidad entre personas o equipos.',
    'The transfer of context or responsibility between people or teams.',
    'Include the deployment notes in the handoff to the support team.',
    'Incluí las notas de despliegue en el traspaso al equipo de soporte.'
  ),
  (
    '40000000-0000-4000-8000-000000000098',
    '20000000-0000-4000-8000-000000000009',
    'action item',
    'Tarea de seguimiento concreta acordada durante una reunión.',
    'A specific follow-up task agreed on during a meeting.',
    'I added an action item to document the new alert threshold.',
    'Agregué una tarea de seguimiento para documentar el nuevo umbral de alerta.'
  ),
  (
    '40000000-0000-4000-8000-000000000099',
    '20000000-0000-4000-8000-000000000009',
    'consensus',
    'Acuerdo general alcanzado por un grupo después de deliberar.',
    'General agreement reached by a group after discussion.',
    'We reached consensus on the migration plan after reviewing the risks.',
    'Llegamos a un acuerdo sobre el plan de migración después de revisar los riesgos.'
  ),
  (
    '40000000-0000-4000-8000-000000000100',
    '20000000-0000-4000-8000-000000000009',
    'release notes',
    'Notas de versión: resumen de cambios, correcciones y novedades de una publicación.',
    'A summary of changes, fixes, and new features in a release.',
    'Add the API deprecation notice to the release notes.',
    'Agregá el aviso de obsolescencia de la API a las notas de versión.'
  )
on conflict (id) do nothing;
