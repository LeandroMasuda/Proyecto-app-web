insert into public.decks (id, name)
values
  ('20000000-0000-4000-8000-000000000001', 'Errores y debugging'),
  ('20000000-0000-4000-8000-000000000002', 'Programación'),
  ('20000000-0000-4000-8000-000000000003', 'Bases de datos'),
  ('20000000-0000-4000-8000-000000000004', 'Redes'),
  ('20000000-0000-4000-8000-000000000005', 'Web y APIs'),
  ('20000000-0000-4000-8000-000000000006', 'Testing'),
  ('20000000-0000-4000-8000-000000000007', 'DevOps y despliegue'),
  ('20000000-0000-4000-8000-000000000008', 'Seguridad'),
  ('20000000-0000-4000-8000-000000000009', 'Trabajo en equipo y ágil')
on conflict (id) do nothing;

insert into public.cards (
  id, deck_id, term, meaning_es, meaning_en, example_en, example_es
)
values
  (
    '30000000-0000-4000-8000-000000000001',
    '20000000-0000-4000-8000-000000000001',
    'stack trace',
    'Traza de pila: registro de las llamadas que llevaron al error.',
    'A report of the function calls that led to an error.',
    'The stack trace points to parseUser in src/users.ts:42.',
    'La traza de pila señala a parseUser en src/users.ts:42.'
  ),
  (
    '30000000-0000-4000-8000-000000000002',
    '20000000-0000-4000-8000-000000000001',
    'null pointer',
    'Puntero nulo: referencia que no apunta a ningún objeto válido.',
    'A reference that does not point to a valid object.',
    'TypeError: Cannot read property id of undefined.',
    'TypeError: no se puede leer la propiedad id de un valor undefined.'
  ),
  (
    '30000000-0000-4000-8000-000000000003',
    '20000000-0000-4000-8000-000000000001',
    'syntax error',
    'Error de sintaxis: código que no respeta las reglas del lenguaje.',
    'An error caused by code that violates language syntax rules.',
    'SyntaxError: Unexpected token } in config.json at line 18.',
    'SyntaxError: token } inesperado en config.json, línea 18.'
  ),
  (
    '30000000-0000-4000-8000-000000000004',
    '20000000-0000-4000-8000-000000000001',
    'timeout',
    'Tiempo de espera agotado: límite de tiempo superado antes de completar una operación.',
    'The time limit was reached before an operation completed.',
    'Error: Request timed out after 5000 ms while calling /v1/users.',
    'Error: la solicitud agotó el tiempo de espera después de 5000 ms al llamar a /v1/users.'
  ),
  (
    '30000000-0000-4000-8000-000000000005',
    '20000000-0000-4000-8000-000000000001',
    'race condition',
    'Condición de carrera: resultado impredecible causado por operaciones concurrentes.',
    'Unpredictable behavior caused by concurrent operations accessing shared state.',
    'The race condition appears when two workers update the same record.',
    'La condición de carrera aparece cuando dos procesos actualizan el mismo registro.'
  ),
  (
    '30000000-0000-4000-8000-000000000006',
    '20000000-0000-4000-8000-000000000001',
    'breakpoint',
    'Punto de interrupción: marca que pausa la ejecución durante la depuración.',
    'A marker that pauses program execution during debugging.',
    'Set a breakpoint on line 24 and inspect the request payload.',
    'Poné un punto de interrupción en la línea 24 e inspeccioná el cuerpo de la solicitud.'
  ),
  (
    '30000000-0000-4000-8000-000000000007',
    '20000000-0000-4000-8000-000000000001',
    'reproduce',
    'Reproducir: repetir los pasos que provocan un error.',
    'To repeat the steps that cause a bug.',
    'I can reproduce the crash by submitting an empty form.',
    'Puedo reproducir el fallo al enviar un formulario vacío.'
  ),
  (
    '30000000-0000-4000-8000-000000000008',
    '20000000-0000-4000-8000-000000000001',
    'root cause',
    'Causa raíz: motivo fundamental que origina un problema.',
    'The underlying reason that causes a problem.',
    'The root cause was a missing null check in the response parser.',
    'La causa raíz fue una comprobación de null faltante en el analizador de respuestas.'
  ),
  (
    '30000000-0000-4000-8000-000000000009',
    '20000000-0000-4000-8000-000000000001',
    'regression',
    'Regresión: error nuevo que reaparece después de un cambio.',
    'A bug introduced by a change that breaks previously working behavior.',
    'This patch fixes the regression introduced in the last release.',
    'Este parche corrige la regresión introducida en la última versión.'
  ),
  (
    '30000000-0000-4000-8000-000000000010',
    '20000000-0000-4000-8000-000000000001',
    'log level',
    'Nivel de registro: grado de detalle o severidad de los mensajes registrados.',
    'The severity or detail level used for log messages.',
    'Set the log level to debug and capture the request ID.',
    'Configurá el nivel de registro en debug y guardá el ID de la solicitud.'
  ),
  (
    '30000000-0000-4000-8000-000000000011',
    '20000000-0000-4000-8000-000000000002',
    'variable',
    'Variable: nombre asociado a un valor que puede usarse en el programa.',
    'A named value that can be used by a program.',
    'The variable is undefined when the handler runs.',
    'La variable no está definida cuando se ejecuta el controlador.'
  ),
  (
    '30000000-0000-4000-8000-000000000012',
    '20000000-0000-4000-8000-000000000002',
    'function',
    'Función: bloque de código reutilizable que puede recibir datos y devolver un resultado.',
    'A reusable block of code that can accept input and return a result.',
    'This function returns an empty array when no users match.',
    'Esta función devuelve un arreglo vacío cuando no hay usuarios que coincidan.'
  ),
  (
    '30000000-0000-4000-8000-000000000013',
    '20000000-0000-4000-8000-000000000002',
    'parameter',
    'Parámetro: dato que una función recibe para realizar su tarea.',
    'An input value that a function receives to do its work.',
    'Pass the timeout as a parameter to the retry helper.',
    'Pasá el tiempo de espera como parámetro a la función auxiliar de reintentos.'
  ),
  (
    '30000000-0000-4000-8000-000000000014',
    '20000000-0000-4000-8000-000000000002',
    'return value',
    'Valor de retorno: resultado que una función entrega al terminar.',
    'The result that a function produces when it finishes.',
    'The return value contains the created record and its ID.',
    'El valor de retorno contiene el registro creado y su ID.'
  ),
  (
    '30000000-0000-4000-8000-000000000015',
    '20000000-0000-4000-8000-000000000002',
    'loop',
    'Bucle: estructura que repite una instrucción o bloque de código.',
    'A structure that repeats an instruction or block of code.',
    'The loop stops after it processes the last item.',
    'El bucle se detiene después de procesar el último elemento.'
  ),
  (
    '30000000-0000-4000-8000-000000000016',
    '20000000-0000-4000-8000-000000000002',
    'conditional',
    'Condicional: instrucción que ejecuta código según se cumpla una condición.',
    'A statement that runs code depending on whether a condition is met.',
    'Add a conditional to skip disabled accounts.',
    'Agregá un condicional para omitir las cuentas deshabilitadas.'
  ),
  (
    '30000000-0000-4000-8000-000000000017',
    '20000000-0000-4000-8000-000000000002',
    'exception',
    'Excepción: evento que interrumpe el flujo normal de un programa.',
    'An event that interrupts the normal flow of a program.',
    'Catch the exception and return a clear error message.',
    'Capturá la excepción y devolvé un mensaje de error claro.'
  ),
  (
    '30000000-0000-4000-8000-000000000018',
    '20000000-0000-4000-8000-000000000002',
    'refactor',
    'Refactorizar: reorganizar código sin cambiar su comportamiento observable.',
    'To restructure code without changing its observable behavior.',
    'I refactored the parser without changing its public behavior.',
    'Refactoricé el analizador sin cambiar su comportamiento público.'
  ),
  (
    '30000000-0000-4000-8000-000000000019',
    '20000000-0000-4000-8000-000000000002',
    'dependency',
    'Dependencia: biblioteca o componente que un programa necesita para funcionar.',
    'A library or component that a program relies on.',
    'Update the dependency before using the new API.',
    'Actualizá la dependencia antes de usar la nueva API.'
  ),
  (
    '30000000-0000-4000-8000-000000000020',
    '20000000-0000-4000-8000-000000000002',
    'immutable',
    'Inmutable: que no puede modificarse después de su creación.',
    'Unable to be changed after it has been created.',
    'Keep this configuration immutable after startup.',
    'Mantené esta configuración inmutable después del inicio.'
  ),
  (
    '30000000-0000-4000-8000-000000000021',
    '20000000-0000-4000-8000-000000000003',
    'primary key',
    'Clave primaria: columna o conjunto de columnas que identifica cada fila.',
    'A column or set of columns that uniquely identifies each row.',
    'The primary key uniquely identifies each row in the table.',
    'La clave primaria identifica de forma única cada fila de la tabla.'
  ),
  (
    '30000000-0000-4000-8000-000000000022',
    '20000000-0000-4000-8000-000000000003',
    'foreign key',
    'Clave foránea: columna que referencia una fila de otra tabla.',
    'A column that references a row in another table.',
    'The foreign key points to the account that owns this record.',
    'La clave foránea apunta a la cuenta propietaria de este registro.'
  ),
  (
    '30000000-0000-4000-8000-000000000023',
    '20000000-0000-4000-8000-000000000003',
    'index',
    'Índice: estructura que acelera búsquedas en una o más columnas.',
    'A structure that speeds up searches on one or more columns.',
    'Add an index to speed up searches by email.',
    'Agregá un índice para acelerar las búsquedas por email.'
  ),
  (
    '30000000-0000-4000-8000-000000000024',
    '20000000-0000-4000-8000-000000000003',
    'query plan',
    'Plan de consulta: estrategia que la base de datos elige para ejecutar una consulta.',
    'The strategy a database chooses to execute a query.',
    'The query plan shows a sequential scan on the events table.',
    'El plan de consulta muestra un escaneo secuencial de la tabla events.'
  ),
  (
    '30000000-0000-4000-8000-000000000025',
    '20000000-0000-4000-8000-000000000003',
    'transaction',
    'Transacción: grupo de operaciones que se confirma o revierte como una unidad.',
    'A group of operations that is committed or rolled back as one unit.',
    'Wrap both writes in a transaction so they succeed or fail together.',
    'Incluí ambas escrituras en una transacción para que se confirmen o reviertan juntas.'
  ),
  (
    '30000000-0000-4000-8000-000000000026',
    '20000000-0000-4000-8000-000000000003',
    'rollback',
    'Reversión: acción de deshacer cambios de una transacción.',
    'The action of undoing changes made by a transaction.',
    'Roll back the transaction if validation fails.',
    'Revertí la transacción si falla la validación.'
  ),
  (
    '30000000-0000-4000-8000-000000000027',
    '20000000-0000-4000-8000-000000000003',
    'database migration',
    'Migración de base de datos: cambio versionado en la estructura o los datos de una base.',
    'A versioned change to a database schema or its data.',
    'The migration adds a nullable column before the backfill runs.',
    'La migración agrega una columna que admite null antes de ejecutar la carga inicial.'
  ),
  (
    '30000000-0000-4000-8000-000000000028',
    '20000000-0000-4000-8000-000000000003',
    'normalization',
    'Normalización: organización de datos para reducir duplicaciones e inconsistencias.',
    'The organization of data to reduce duplication and inconsistency.',
    'Normalization keeps customer details from being copied into every order row.',
    'La normalización evita copiar los datos del cliente en cada fila de pedidos.'
  ),
  (
    '30000000-0000-4000-8000-000000000029',
    '20000000-0000-4000-8000-000000000003',
    'deadlock',
    'Interbloqueo: situación en la que transacciones esperan entre sí indefinidamente.',
    'A situation where transactions wait on each other and cannot proceed.',
    'The transaction failed after a deadlock was detected; retry the request.',
    'La transacción falló al detectarse un interbloqueo; reintentá la solicitud.'
  ),
  (
    '30000000-0000-4000-8000-000000000030',
    '20000000-0000-4000-8000-000000000003',
    'connection pool',
    'Grupo de conexiones: conjunto de conexiones reutilizables con la base de datos.',
    'A set of reusable connections to a database.',
    'The connection pool is exhausted; check for clients that are not released.',
    'Se agotó el grupo de conexiones; revisá si hay clientes que no se liberan.'
  ),
  (
    '30000000-0000-4000-8000-000000000031',
    '20000000-0000-4000-8000-000000000004',
    'DNS lookup',
    'Resolución DNS: búsqueda de la dirección IP asociada a un nombre de dominio.',
    'The process of finding the IP address associated with a domain name.',
    'DNS lookup failed for api.example.test; check the resolver settings.',
    'Falló la resolución DNS de api.example.test; revisá la configuración del servidor DNS.'
  ),
  (
    '30000000-0000-4000-8000-000000000032',
    '20000000-0000-4000-8000-000000000004',
    'IP address',
    'Dirección IP: identificador numérico de un dispositivo en una red.',
    'A numeric identifier for a device on a network.',
    'The server assigned 203.0.113.18 as the client IP address.',
    'El servidor asignó 203.0.113.18 como dirección IP del cliente.'
  ),
  (
    '30000000-0000-4000-8000-000000000033',
    '20000000-0000-4000-8000-000000000004',
    'port',
    'Puerto: punto de comunicación identificado por un número en un dispositivo.',
    'A numbered communication endpoint on a device.',
    'Port 5432 is blocked between the app and the database.',
    'El puerto 5432 está bloqueado entre la aplicación y la base de datos.'
  ),
  (
    '30000000-0000-4000-8000-000000000034',
    '20000000-0000-4000-8000-000000000004',
    'packet loss',
    'Pérdida de paquetes: datos que no llegan a destino durante una transmisión.',
    'Data packets that fail to reach their destination during transmission.',
    'Packet loss increased to 8 percent during the upload.',
    'La pérdida de paquetes aumentó al 8 por ciento durante la carga.'
  ),
  (
    '30000000-0000-4000-8000-000000000035',
    '20000000-0000-4000-8000-000000000004',
    'latency',
    'Latencia: tiempo que tarda un dato en viajar desde el origen hasta el destino.',
    'The time it takes data to travel from its source to its destination.',
    'The p95 latency for this endpoint exceeded 400 ms.',
    'La latencia p95 de este endpoint superó los 400 ms.'
  ),
  (
    '30000000-0000-4000-8000-000000000036',
    '20000000-0000-4000-8000-000000000004',
    'TLS handshake',
    'Negociación TLS: intercambio inicial para establecer una conexión cifrada.',
    'The initial exchange that establishes an encrypted connection.',
    'TLS handshake failed because the certificate chain is incomplete.',
    'Falló la negociación TLS porque la cadena de certificados está incompleta.'
  ),
  (
    '30000000-0000-4000-8000-000000000037',
    '20000000-0000-4000-8000-000000000004',
    'firewall',
    'Cortafuegos: sistema que filtra el tráfico de red según reglas de seguridad.',
    'A system that filters network traffic according to security rules.',
    'The firewall rejected inbound traffic on port 443.',
    'El cortafuegos rechazó el tráfico entrante en el puerto 443.'
  ),
  (
    '30000000-0000-4000-8000-000000000038',
    '20000000-0000-4000-8000-000000000004',
    'proxy server',
    'Servidor proxy: intermediario que reenvía solicitudes entre un cliente y otro servidor.',
    'An intermediary that forwards requests between a client and another server.',
    'The proxy server returned 502 while forwarding the request.',
    'El servidor proxy devolvió 502 al reenviar la solicitud.'
  ),
  (
    '30000000-0000-4000-8000-000000000039',
    '20000000-0000-4000-8000-000000000004',
    'socket',
    'Socket: punto de conexión que permite intercambiar datos entre procesos.',
    'An endpoint that allows processes to exchange data.',
    'The socket closed before the client received the response.',
    'El socket se cerró antes de que el cliente recibiera la respuesta.'
  ),
  (
    '30000000-0000-4000-8000-000000000040',
    '20000000-0000-4000-8000-000000000004',
    'bandwidth',
    'Ancho de banda: cantidad máxima de datos que una conexión puede transmitir.',
    'The maximum amount of data a connection can transmit.',
    'Available bandwidth dropped when the backup started.',
    'El ancho de banda disponible bajó cuando comenzó la copia de seguridad.'
  ),
  (
    '30000000-0000-4000-8000-000000000041',
    '20000000-0000-4000-8000-000000000005',
    'endpoint',
    'Endpoint: URL o ruta donde una API recibe solicitudes para una operación.',
    'A URL or path where an API accepts requests for an operation.',
    'POST /v1/users is the endpoint that creates an account.',
    'POST /v1/users es el endpoint que crea una cuenta.'
  ),
  (
    '30000000-0000-4000-8000-000000000042',
    '20000000-0000-4000-8000-000000000005',
    'HTTP status code',
    'Código de estado HTTP: número que indica el resultado de una solicitud HTTP.',
    'A number that indicates the result of an HTTP request.',
    'The API returned HTTP status code 429 for this client.',
    'La API devolvió el código de estado HTTP 429 para este cliente.'
  ),
  (
    '30000000-0000-4000-8000-000000000043',
    '20000000-0000-4000-8000-000000000005',
    'request body',
    'Cuerpo de la solicitud: datos que el cliente envía junto con una solicitud.',
    'The data a client sends as part of a request.',
    'Send the filter options in the request body as JSON.',
    'Enviá las opciones de filtro en el cuerpo de la solicitud como JSON.'
  ),
  (
    '30000000-0000-4000-8000-000000000044',
    '20000000-0000-4000-8000-000000000005',
    'response header',
    'Encabezado de respuesta: metadato que el servidor envía junto con la respuesta.',
    'Metadata the server sends along with a response.',
    'The response header Content-Type should be application/json.',
    'El encabezado de respuesta Content-Type debería ser application/json.'
  ),
  (
    '30000000-0000-4000-8000-000000000045',
    '20000000-0000-4000-8000-000000000005',
    'payload',
    'Carga útil: contenido de datos transportado en una solicitud o respuesta.',
    'The data carried in a request or response.',
    'The payload is missing the required email field.',
    'A la carga útil le falta el campo email obligatorio.'
  ),
  (
    '30000000-0000-4000-8000-000000000046',
    '20000000-0000-4000-8000-000000000005',
    'authentication token',
    'Token de autenticación: credencial que demuestra la identidad o los permisos de un usuario.',
    'A credential that proves a user identity or permissions.',
    'The authentication token expired; request a new one.',
    'El token de autenticación venció; solicitá uno nuevo.'
  ),
  (
    '30000000-0000-4000-8000-000000000047',
    '20000000-0000-4000-8000-000000000005',
    'rate limit',
    'Límite de solicitudes: cantidad máxima de solicitudes permitidas en un período.',
    'The maximum number of requests allowed during a period.',
    'The rate limit resets in 60 seconds; retry after that.',
    'El límite de solicitudes se restablece en 60 segundos; reintentá después.'
  ),
  (
    '30000000-0000-4000-8000-000000000048',
    '20000000-0000-4000-8000-000000000005',
    'pagination',
    'Paginación: división de resultados en páginas para consultarlos por partes.',
    'The division of results into pages so they can be fetched in parts.',
    'Use pagination to fetch the next page of results.',
    'Usá paginación para obtener la siguiente página de resultados.'
  ),
  (
    '30000000-0000-4000-8000-000000000049',
    '20000000-0000-4000-8000-000000000005',
    'CORS',
    'CORS: mecanismo que controla qué sitios pueden hacer solicitudes desde el navegador.',
    'A mechanism that controls which sites can make browser requests.',
    'The browser blocked the request because the CORS origin was not allowed.',
    'El navegador bloqueó la solicitud porque el origen no estaba permitido por CORS.'
  ),
  (
    '30000000-0000-4000-8000-000000000050',
    '20000000-0000-4000-8000-000000000005',
    'webhook',
    'Webhook: solicitud HTTP que un servicio envía cuando ocurre un evento.',
    'An HTTP request a service sends when an event occurs.',
    'Webhook delivery failed; retry with the same event ID.',
    'Falló la entrega del webhook; reintentá con el mismo ID de evento.'
  ),
  (
    '30000000-0000-4000-8000-000000000051',
    '20000000-0000-4000-8000-000000000006',
    'unit test',
    'Prueba unitaria: verificación aislada de una función o unidad pequeña de código.',
    'An isolated check of a function or small unit of code.',
    'The unit test covers the formatter with an empty string.',
    'La prueba unitaria verifica el formateador con una cadena vacía.'
  ),
  (
    '30000000-0000-4000-8000-000000000052',
    '20000000-0000-4000-8000-000000000006',
    'integration test',
    'Prueba de integración: verificación de la interacción entre varios componentes.',
    'A check that verifies how multiple components work together.',
    'The integration test verifies that signup writes a profile row.',
    'La prueba de integración verifica que el registro cree una fila de perfil.'
  ),
  (
    '30000000-0000-4000-8000-000000000053',
    '20000000-0000-4000-8000-000000000006',
    'end-to-end test',
    'Prueba de extremo a extremo: verificación de un flujo completo desde la perspectiva del usuario.',
    'A check of a complete workflow from the user perspective.',
    'The end-to-end test completes checkout in a real browser.',
    'La prueba de extremo a extremo completa la compra en un navegador real.'
  ),
  (
    '30000000-0000-4000-8000-000000000054',
    '20000000-0000-4000-8000-000000000006',
    'test fixture',
    'Datos de prueba: datos o estado preparados para ejecutar pruebas.',
    'Data or state prepared for running tests.',
    'Load this test fixture before running the parser cases.',
    'Cargá estos datos de prueba antes de ejecutar los casos del analizador.'
  ),
  (
    '30000000-0000-4000-8000-000000000055',
    '20000000-0000-4000-8000-000000000006',
    'mock object',
    'Objeto simulado: reemplazo controlado de una dependencia durante una prueba.',
    'A controlled replacement for a dependency during a test.',
    'Replace the billing gateway with a mock object in this test.',
    'Reemplazá la pasarela de pagos por un objeto simulado en esta prueba.'
  ),
  (
    '30000000-0000-4000-8000-000000000056',
    '20000000-0000-4000-8000-000000000006',
    'assertion',
    'Aserción: comprobación de que un resultado coincide con lo esperado.',
    'A check that a result matches an expected value.',
    'Assertion failed: expected 201, received 500.',
    'Falló la aserción: se esperaba 201, se recibió 500.'
  ),
  (
    '30000000-0000-4000-8000-000000000057',
    '20000000-0000-4000-8000-000000000006',
    'test coverage',
    'Cobertura de pruebas: medida de cuánto código ejecutan las pruebas.',
    'A measure of how much code is executed by tests.',
    'Test coverage increased after we exercised the error branch.',
    'La cobertura de pruebas aumentó después de ejercitar la rama de error.'
  ),
  (
    '30000000-0000-4000-8000-000000000058',
    '20000000-0000-4000-8000-000000000006',
    'flaky test',
    'Prueba inestable: prueba que falla de forma intermitente sin cambios en el código.',
    'A test that fails intermittently without code changes.',
    'This flaky test fails only when the CI runner is under heavy load.',
    'Esta prueba inestable falla solo cuando el ejecutor de CI está muy cargado.'
  ),
  (
    '30000000-0000-4000-8000-000000000059',
    '20000000-0000-4000-8000-000000000006',
    'test suite',
    'Conjunto de pruebas: colección de pruebas que se ejecutan como grupo.',
    'A collection of tests that run as a group.',
    'Run the full test suite before merging the change.',
    'Ejecutá todo el conjunto de pruebas antes de integrar el cambio.'
  ),
  (
    '30000000-0000-4000-8000-000000000060',
    '20000000-0000-4000-8000-000000000006',
    'acceptance criteria',
    'Criterios de aceptación: condiciones que una funcionalidad debe cumplir para considerarse terminada.',
    'Conditions a feature must meet to be considered complete.',
    'The acceptance criteria require an error message for invalid input.',
    'Los criterios de aceptación requieren un mensaje de error para datos inválidos.'
  ),
  (
    '30000000-0000-4000-8000-000000000061',
    '20000000-0000-4000-8000-000000000007',
    'continuous integration',
    'Integración continua: ejecución automática de verificaciones ante cada cambio.',
    'Automatic execution of checks whenever code changes.',
    'Continuous integration runs lint and tests on every pull request.',
    'La integración continua ejecuta el linter y las pruebas en cada solicitud de integración.'
  ),
  (
    '30000000-0000-4000-8000-000000000062',
    '20000000-0000-4000-8000-000000000007',
    'continuous delivery',
    'Entrega continua: preparación automática de software para su publicación.',
    'The automated preparation of software so it is ready for release.',
    'Continuous delivery publishes a release candidate after all checks pass.',
    'La entrega continua publica una versión candidata después de que pasan todas las verificaciones.'
  ),
  (
    '30000000-0000-4000-8000-000000000063',
    '20000000-0000-4000-8000-000000000007',
    'deployment pipeline',
    'Canalización de despliegue: pasos automatizados para compilar, probar y publicar software.',
    'Automated steps used to build, test, and release software.',
    'The deployment pipeline stopped because the image scan failed.',
    'La canalización de despliegue se detuvo porque falló el análisis de la imagen.'
  ),
  (
    '30000000-0000-4000-8000-000000000064',
    '20000000-0000-4000-8000-000000000007',
    'container image',
    'Imagen de contenedor: paquete inmutable con una aplicación y sus dependencias.',
    'An immutable package containing an application and its dependencies.',
    'Tag the container image with the commit SHA before pushing it.',
    'Etiquetá la imagen de contenedor con el SHA del commit antes de subirla.'
  ),
  (
    '30000000-0000-4000-8000-000000000065',
    '20000000-0000-4000-8000-000000000007',
    'environment variable',
    'Variable de entorno: valor de configuración proporcionado al proceso desde su entorno.',
    'A configuration value provided to a process by its environment.',
    'Store the staging URL as an environment variable, not in source code.',
    'Guardá la URL de staging como variable de entorno, no en el código fuente.'
  ),
  (
    '30000000-0000-4000-8000-000000000066',
    '20000000-0000-4000-8000-000000000007',
    'health check',
    'Comprobación de estado: verificación automática de que un servicio está disponible.',
    'An automated check that verifies a service is available.',
    'The health check failed, so the orchestrator restarted the service.',
    'Falló la comprobación de estado, así que el orquestador reinició el servicio.'
  ),
  (
    '30000000-0000-4000-8000-000000000067',
    '20000000-0000-4000-8000-000000000007',
    'rollback strategy',
    'Estrategia de reversión: procedimiento para volver a una versión anterior estable.',
    'A procedure for returning to a previous stable version.',
    'Use the rollback strategy if error rates stay above the threshold.',
    'Usá la estrategia de reversión si la tasa de errores supera el umbral.'
  ),
  (
    '30000000-0000-4000-8000-000000000068',
    '20000000-0000-4000-8000-000000000007',
    'blue-green deployment',
    'Despliegue azul-verde: publicación que alterna entre dos entornos para reducir interrupciones.',
    'A release method that switches between two environments to reduce downtime.',
    'Blue-green deployment keeps the old version available during release.',
    'El despliegue azul-verde mantiene disponible la versión anterior durante la publicación.'
  ),
  (
    '30000000-0000-4000-8000-000000000069',
    '20000000-0000-4000-8000-000000000007',
    'artifact registry',
    'Registro de artefactos: servicio que almacena y distribuye paquetes compilados e imágenes.',
    'A service that stores and distributes built packages and images.',
    'Push the signed build artifact to the registry.',
    'Subí el artefacto de compilación firmado al registro.'
  ),
  (
    '30000000-0000-4000-8000-000000000070',
    '20000000-0000-4000-8000-000000000007',
    'infrastructure as code',
    'Infraestructura como código: administración de infraestructura mediante archivos versionados.',
    'The management of infrastructure through versioned files.',
    'Keep the infrastructure as code in the reviewed repository.',
    'Mantené la infraestructura como código en el repositorio revisado.'
  ),
  (
    '30000000-0000-4000-8000-000000000071',
    '20000000-0000-4000-8000-000000000008',
    'vulnerability',
    'Vulnerabilidad: debilidad que puede ser aprovechada para afectar un sistema.',
    'A weakness that could be exploited to affect a system.',
    'The scanner reported a vulnerability in the outdated package.',
    'El escáner informó una vulnerabilidad en el paquete desactualizado.'
  ),
  (
    '30000000-0000-4000-8000-000000000072',
    '20000000-0000-4000-8000-000000000008',
    'SQL injection',
    'Inyección SQL: ataque que introduce SQL malicioso en una consulta.',
    'An attack that inserts malicious SQL into a query.',
    'Use parameterized queries to prevent SQL injection.',
    'Usá consultas parametrizadas para prevenir la inyección SQL.'
  ),
  (
    '30000000-0000-4000-8000-000000000073',
    '20000000-0000-4000-8000-000000000008',
    'cross-site scripting',
    'Secuencia de comandos entre sitios: ataque que ejecuta scripts maliciosos en el navegador de otra persona.',
    'An attack that runs malicious scripts in another user browser.',
    'Escape untrusted HTML to prevent cross-site scripting.',
    'Escapá el HTML no confiable para prevenir secuencias de comandos entre sitios.'
  ),
  (
    '30000000-0000-4000-8000-000000000074',
    '20000000-0000-4000-8000-000000000008',
    'least privilege',
    'Privilegio mínimo: principio de otorgar solo los permisos necesarios.',
    'The principle of granting only the permissions that are required.',
    'The service account follows least privilege and cannot delete users.',
    'La cuenta de servicio aplica el principio de privilegio mínimo y no puede borrar usuarios.'
  ),
  (
    '30000000-0000-4000-8000-000000000075',
    '20000000-0000-4000-8000-000000000008',
    'secret rotation',
    'Rotación de secretos: reemplazo periódico de credenciales confidenciales.',
    'The periodic replacement of confidential credentials.',
    'Schedule secret rotation after the deployment is complete.',
    'Programá la rotación de secretos después de completar el despliegue.'
  ),
  (
    '30000000-0000-4000-8000-000000000076',
    '20000000-0000-4000-8000-000000000008',
    'encryption at rest',
    'Cifrado en reposo: protección criptográfica de datos almacenados.',
    'Cryptographic protection for stored data.',
    'Enable encryption at rest for the production database.',
    'Activá el cifrado en reposo para la base de datos de producción.'
  ),
  (
    '30000000-0000-4000-8000-000000000077',
    '20000000-0000-4000-8000-000000000008',
    'hash function',
    'Función hash: algoritmo que transforma datos en una huella de longitud fija.',
    'An algorithm that transforms data into a fixed-length digest.',
    'Store the password hash produced by a secure hash function.',
    'Guardá el hash de la contraseña producido por una función hash segura.'
  ),
  (
    '30000000-0000-4000-8000-000000000078',
    '20000000-0000-4000-8000-000000000008',
    'multi-factor authentication',
    'Autenticación multifactor: verificación de identidad mediante más de un factor.',
    'Identity verification that uses more than one factor.',
    'Require multi-factor authentication for administrator accounts.',
    'Exigí autenticación multifactor para las cuentas de administrador.'
  ),
  (
    '30000000-0000-4000-8000-000000000079',
    '20000000-0000-4000-8000-000000000008',
    'threat model',
    'Modelo de amenazas: análisis de posibles atacantes, objetivos y riesgos.',
    'An analysis of potential attackers, targets, and risks.',
    'Update the threat model before exposing the new endpoint.',
    'Actualizá el modelo de amenazas antes de exponer el nuevo endpoint.'
  ),
  (
    '30000000-0000-4000-8000-000000000080',
    '20000000-0000-4000-8000-000000000008',
    'security patch',
    'Parche de seguridad: actualización que corrige una vulnerabilidad.',
    'An update that fixes a security vulnerability.',
    'Apply the security patch before the next production release.',
    'Aplicá el parche de seguridad antes de la próxima versión de producción.'
  ),
  (
    '30000000-0000-4000-8000-000000000081',
    '20000000-0000-4000-8000-000000000009',
    'sprint planning',
    'Planificación del sprint: reunión para definir el objetivo y el trabajo de un sprint.',
    'A meeting to define the goal and work for a sprint.',
    'We will discuss the API changes during sprint planning.',
    'Vamos a conversar sobre los cambios de la API durante la planificación del sprint.'
  ),
  (
    '30000000-0000-4000-8000-000000000082',
    '20000000-0000-4000-8000-000000000009',
    'product backlog',
    'Lista de producto: lista priorizada de funcionalidades, mejoras y correcciones.',
    'A prioritized list of features, improvements, and fixes.',
    'Move the accessibility fix higher in the product backlog.',
    'Subí la corrección de accesibilidad en la lista de producto.'
  ),
  (
    '30000000-0000-4000-8000-000000000083',
    '20000000-0000-4000-8000-000000000009',
    'user story',
    'Historia de usuario: descripción breve de una necesidad desde la perspectiva del usuario.',
    'A short description of a need from the user perspective.',
    'The user story says that editors can restore archived articles.',
    'La historia de usuario dice que los editores pueden restaurar artículos archivados.'
  ),
  (
    '30000000-0000-4000-8000-000000000084',
    '20000000-0000-4000-8000-000000000009',
    'definition of done',
    'Definición de terminado: criterios acordados para considerar completo un elemento de trabajo.',
    'Agreed criteria for considering a work item complete.',
    'The definition of done requires tests and updated documentation.',
    'La definición de terminado requiere pruebas y documentación actualizada.'
  ),
  (
    '30000000-0000-4000-8000-000000000085',
    '20000000-0000-4000-8000-000000000009',
    'daily stand-up',
    'Reunión diaria: encuentro breve para compartir avances, próximos pasos y bloqueos.',
    'A short meeting to share progress, next steps, and blockers.',
    'I will bring the deployment blocker to the daily stand-up.',
    'Voy a plantear el bloqueo del despliegue en la reunión diaria.'
  ),
  (
    '30000000-0000-4000-8000-000000000086',
    '20000000-0000-4000-8000-000000000009',
    'sprint retrospective',
    'Retrospectiva del sprint: reunión para identificar mejoras después de un sprint.',
    'A meeting to identify improvements after a sprint.',
    'At the sprint retrospective, we agreed to shorten review times.',
    'En la retrospectiva del sprint, acordamos reducir los tiempos de revisión.'
  ),
  (
    '30000000-0000-4000-8000-000000000087',
    '20000000-0000-4000-8000-000000000009',
    'code review',
    'Revisión de código: análisis de cambios para detectar problemas y mejorar su calidad.',
    'An examination of code changes to find issues and improve quality.',
    'Code review: could you add a test for the empty response case?',
    'Revisión de código: ¿podrías agregar una prueba para el caso de respuesta vacía?'
  ),
  (
    '30000000-0000-4000-8000-000000000088',
    '20000000-0000-4000-8000-000000000009',
    'pair programming',
    'Programación en pareja: práctica en la que dos personas trabajan juntas en el mismo código.',
    'A practice where two people work together on the same code.',
    'We used pair programming to debug the caching issue.',
    'Usamos programación en pareja para depurar el problema de caché.'
  ),
  (
    '30000000-0000-4000-8000-000000000089',
    '20000000-0000-4000-8000-000000000009',
    'technical debt',
    'Deuda técnica: costo futuro generado por decisiones técnicas que requieren mejoras posteriores.',
    'Future cost created by technical choices that need later improvement.',
    'This follow-up issue will reduce technical debt in the importer.',
    'Esta tarea posterior va a reducir la deuda técnica del importador.'
  ),
  (
    '30000000-0000-4000-8000-000000000090',
    '20000000-0000-4000-8000-000000000009',
    'blocker',
    'Bloqueo: impedimento que evita avanzar con una tarea.',
    'An issue that prevents work from moving forward.',
    'The missing test credentials are a blocker for the release.',
    'La falta de credenciales de prueba es un bloqueo para la publicación.'
  )
on conflict (id) do nothing;
