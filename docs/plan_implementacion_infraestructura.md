# Plan de Implementación: Sincronización app-finance → app-infraestructura

**Versión:** 4.0 (Ajustado tras diagnóstico de conectividad)
**Fecha:** 2026-05-18

---

## 🎯 Objetivo
Automatizar la sincronización de registros: cuando se guarde un gasto en **app-finance** con la categoría **"Habilitación de Infraestructura"**, se debe crear automáticamente un registro correspondiente en la base de datos de **app-infraestructura** (`compras_materiales` o `mano_de_obra`).

---

## 🏗️ Arquitectura de la Solución
Se utiliza un **segundo cliente de Supabase** en `app-finance` que se conecta directamente a la instancia Supabase de `app-infraestructura`.

*   **Sin Backend intermedio:** La comunicación se realiza directamente desde el frontend de `app-finance` a la API de Supabase de `app-infraestructura`.
*   **Bypass de RLS mediante User ID fijo:** Dado que las tablas en `app-infraestructura` tienen Row Level Security (RLS) habilitado y asignado al UUID del usuario propietario (`2a6fe7a2-99c0-4423-a747-e0fcf637cdcf`), la inserción desde `app-finance` (usando la llave pública `anon`) requiere inyectar este UUID explícitamente en el campo `user_id` de los inserts y crear una política SQL que lo permita.

---

## ✅ Fases Completadas (Ya Implementado en Código)

Las siguientes modificaciones **ya han sido codificadas** en `app-finance`:

1.  **Configuración de Entorno:**
    *   Variables `VITE_INFRA_SUPABASE_URL` y `VITE_INFRA_SUPABASE_ANON_KEY` añadidas a `.env` y `.env.example`.
2.  **Servicio de Sincronización:**
    *   Creado `src/services/infraSync.js` que inicializa el cliente secundario de Supabase.
    *   Lógica implementada para mapear los campos (ej. `amount` -> `costo_unitario` y `subtotal`, o `importe`) y enviar el `user_id` del propietario.
3.  **Modificación de la UI (`TransactionModal.jsx`):**
    *   Se añadió el selector condicional de "Subtipo" (Compra de Materiales / Pago de Mano de Obra). Solo se muestra si la categoría es "Habilitación de Infraestructura".
4.  **Disparador en `App.jsx`:**
    *   Tras un insert exitoso de una transacción, se invoca `sincronizarConInfraestructura()` si la categoría coincide y hay un subtipo seleccionado.

---

## ⚠️ Fases Pendientes (Por Ejecutar)

Durante las pruebas de conectividad (ejecutando `test_infra_sync.mjs`), descubrimos que la URL actual `https://app-infraestructura-supabase.educadigital.cloud` devuelve un error **404 Page Not Found** al intentar acceder a la API de Supabase. Esto impide realizar las inserciones directas o ejecutar el SQL remotamente.

A continuación, los pasos necesarios para completar la integración:

### Paso 1: Resolver el Enrutamiento de la API de Supabase
El dominio `https://app-infraestructura-supabase.educadigital.cloud` parece no estar enrutando correctamente las peticiones REST (`/rest/v1/...`) hacia el contenedor de la API (Kong/PostgREST) en el VPS (Dokploy/Traefik).
*   **Acción requerida:** Revisar la configuración del contenedor de Supabase de Infraestructura en Dokploy. Asegurarse de que el puerto correcto (típicamente el puerto 8000 para Kong, que expone el REST API) esté expuesto y enrutado bajo ese dominio.

### Paso 2: Habilitar Permisos RLS para Sincronización
Una vez que la conexión a Supabase funcione, debemos permitir que el cliente "anónimo" de `app-finance` pueda insertar registros en `app-infraestructura`, siempre y cuando proporcione el `user_id` correcto del dueño.

*   **Acción requerida:** Ejecutar este script SQL directamente en el panel SQL de Supabase de **app-infraestructura**:

```sql
-- Permitir INSERT desde app-finance (anon key) siempre que se envíe el user_id del propietario
DROP POLICY IF EXISTS "finance_sync_insert_compras" ON compras_materiales;
CREATE POLICY "finance_sync_insert_compras" ON compras_materiales
  FOR INSERT TO anon WITH CHECK (user_id = '2a6fe7a2-99c0-4423-a747-e0fcf637cdcf');

DROP POLICY IF EXISTS "finance_sync_insert_mano_obra" ON mano_de_obra;
CREATE POLICY "finance_sync_insert_mano_obra" ON mano_de_obra
  FOR INSERT TO anon WITH CHECK (user_id = '2a6fe7a2-99c0-4423-a747-e0fcf637cdcf');
```

### Paso 3: Verificar Categoría en app-finance
*   Asegurarse de que exista exactamente la categoría **"Habilitación de Infraestructura"** bajo el tipo `expense` (gasto) en la configuración de la app de finanzas.

### Paso 4: Prueba End-to-End Final
1.  Correr el servidor local de app-finance (`npm run dev`).
2.  Crear un nuevo gasto con la categoría "Habilitación de Infraestructura".
3.  Seleccionar un subtipo (ej. "Compra de Materiales").
4.  Guardar y revisar la consola de desarrollo (buscar mensajes de `[InfraSync]`).
5.  Ir a la app de infraestructura y confirmar que el registro se creó correctamente con los montos exactos.
