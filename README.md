# PENSIÓN MAÑICA

Web estática para publicar en Vercel. El calendario muestra los turnos de 2027 y el formulario envía solicitudes a Supabase. La zona de administración permite iniciar sesión con el usuario creado en Supabase Auth, consultar solicitudes y aceptarlas o rechazarlas.

## Configuración incluida
- Project URL: `https://utjlqdpvkvlhhxzqoyxq.supabase.co`
- Usa la clave pública `sb_publishable_` en el navegador. Nunca añadas una clave `sb_secret_` o `service_role` al HTML.
- Tabla esperada: `public.visit_requests` con columnas `visitor_name`, `visit_date`, `visit_time`, `guest_count`, `companions`, `message`, `status`, `created_at`.
- La seguridad depende de las políticas RLS ya configuradas en Supabase: inserción pública solo con estado `pending`; lectura y actualización solo para el usuario administrador autorizado.

## Publicación
Sube el contenido de esta carpeta a un repositorio GitHub y conéctalo a Vercel, o importa el proyecto desde Vercel. No requiere proceso de compilación: el archivo de entrada es `index.html`.

## Comprobaciones antes de compartir
1. Publica el sitio en Vercel con HTTPS.
2. Envía una solicitud de prueba desde una ventana privada y comprueba que aparece en Supabase.
3. Entra en la zona de anfitriona con el usuario Auth y acepta/rechaza la solicitud.
4. Comprueba que una persona no autenticada no puede consultar las solicitudes.
