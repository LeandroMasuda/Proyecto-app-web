# Inglés técnico

Aplicación web para estudiar inglés técnico de informática con registro,
inicio y cierre de sesión, listado protegido de mazos y una pantalla de estudio
con repetición espaciada.

## Requisitos

- Node.js 20.9 o posterior
- Una cuenta/proyecto de Supabase

## Configuración de Supabase

1. Creá un proyecto desde [supabase.com/dashboard](https://supabase.com/dashboard)
   y esperá a que la base de datos termine de aprovisionarse.
2. En el proyecto, abrí **Connect** y copiá la URL del proyecto y su clave
   **Publishable** (`sb_publishable_...`). No uses la clave `service_role` ni la
   incluyas en archivos de la aplicación.
3. En **SQL Editor**, abrí una consulta nueva, copiá el contenido de
   [`supabase/migrations/20261228000000_create_learning_schema.sql`](./supabase/migrations/20261228000000_create_learning_schema.sql)
   y ejecutalo. Esto crea las tablas, habilita RLS, agrega las políticas y
   carga el mazo de Git con 10 cartas. Ejecutá esta migración una sola vez por
   proyecto de Supabase.
4. Para agregar los nueve mazos nuevos con 90 cartas, ejecutá también una sola
   vez [`supabase/migrations/20261228233400_add_nine_technical_decks.sql`](./supabase/migrations/20261228233400_add_nine_technical_decks.sql)
   en **SQL Editor**. La migración es idempotente y no borra ni modifica el
   progreso existente.
5. Para agregar 100 cartas más (10 por mazo), ejecutá
   [`supabase/migrations/20261228234900_add_100_workplace_cards.sql`](./supabase/migrations/20261228234900_add_100_workplace_cards.sql)
   en **SQL Editor**. Es idempotente y no altera el progreso. La pantalla de
   estudio ya carga todas las cartas del mazo y sus repasos pendientes; no hace
   falta una migración adicional para ello.
6. En **Authentication → Sign In / Providers → Email**, habilitá el proveedor
   Email y dejá activada la confirmación de email (**Confirm email**). Así el
   usuario debe abrir el enlace recibido antes de poder iniciar sesión.
7. En **Authentication → URL Configuration**, configurá:
   - **Site URL**: `http://localhost:3000`
   - **Redirect URLs**: agregá `http://localhost:3000/auth/confirm`

   Para un despliegue, reemplazá la URL del sitio y agregá también la URL exacta
   de callback del dominio desplegado. La plantilla predeterminada de
   confirmación de Supabase funciona con el callback de la aplicación.
8. En proyectos alojados, el envío de email de prueba de Supabase puede tener
   límites. Para uso real, configurá un proveedor SMTP en los ajustes de Auth.

## Variables locales

Desde la carpeta del proyecto, copiá el archivo de ejemplo a `.env.local`:

```powershell
Copy-Item .env.example .env.local
```

Completá estos valores con los datos de **Connect**:

```dotenv
NEXT_PUBLIC_SUPABASE_URL=https://tu-proyecto.supabase.co
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=sb_publishable_...
NEXT_PUBLIC_SITE_URL=http://localhost:3000
```

`.env.local` y otros archivos `.env*` están excluidos de Git. Solo
`.env.example`, que contiene valores de muestra, está permitido. La clave
publishable está diseñada para usarse desde aplicaciones; la protección de los
datos depende de RLS. La clave `service_role` nunca debe agregarse al cliente.

## Ejecutar y probar

```powershell
npm run dev
```

1. Abrí `http://localhost:3000/signup` y registrate con un email real.
2. Abrí el enlace de confirmación recibido; debe volver a
   `/auth/confirm` y completar el inicio de sesión.
3. La aplicación te llevará a `/decks`, que muestra los mazos disponibles.
4. Cerrá sesión y comprobá que `/decks` te redirija al inicio de sesión.
5. Iniciá sesión nuevamente para comprobar que la lista de mazos solo aparece
   dentro de una sesión autenticada.

Para validar la compilación de producción:

```powershell
npm run build
```
