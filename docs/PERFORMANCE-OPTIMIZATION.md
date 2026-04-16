# Optimización de Rendimiento

## Problema
La aplicación está experimentando timeouts al cargar datos desde Supabase, especialmente con grandes volúmenes de transacciones (3000+ registros).

## Solución Implementada

### 1. Carga Incremental de Datos
- Las transacciones se cargan en lotes de 500 registros
- La UI se actualiza incrementalmente mostrando el progreso
- Se eliminaron los timeouts artificiales que causaban errores

### 2. Actualización de Estado en Tiempo Real
- La pantalla de carga muestra cuántas transacciones se han cargado
- Los datos se muestran gradualmente mientras se cargan más registros

## Acciones Requeridas - IMPORTANTE

### Ejecutar Índices en Supabase

Para mejorar significativamente el rendimiento de las consultas, **debes ejecutar el siguiente script SQL** en tu panel de Supabase:

1. Ve a tu dashboard de Supabase
2. Navega a **SQL Editor** (en el menú lateral)
3. Abre el archivo `database-indexes.sql` (en la raíz del proyecto)
4. Copia y pega el contenido en el SQL Editor
5. Ejecuta el script

**Este script crea índices en:**
- `transactions(user_id, date DESC)` - Optimiza consultas por usuario y fecha
- `categories(user_id)` - Optimiza carga de categorías
- `entidades(user_id)` - Optimiza consultas de entidades
- `saldos(user_id)` - Optimiza consultas de saldos

### Verificar Índices Creados

Después de ejecutar el script, puedes verificar que los índices se crearon correctamente con la consulta incluida en el archivo SQL.

## Otros Cambios Realizados

### Aumento del Timeout Global
- El timeout de `fetchWithTimeout` se aumentó de 15s a 30s
- Esto permite consultas más largas sin errores prematuros

### Batch Size Optimizado
- Las transacciones se cargan en lotes de 500 (antes 1000)
- Esto reduce la carga de memoria y mejora la respuesta incremental

## Si el Problema Persiste

1. **Verifica la conectividad** con tu servidor Supabase:
   ```bash
   curl -I https://app-finance-supabase.educadigital.cloud
   ```

2. **Revisa los logs de Supabase** en el dashboard para identificar consultas lentas

3. **Considera añadir más RAM/CPU** a tu instancia de Supabase si está bajo carga pesada

4. **Limpia datos antiguos** si tienes más de 10,000 transacciones:
   - Archiva transacciones de años anteriores
   - Elimina datos de prueba o duplicados

## Métricas de Rendimiento Esperadas

Después de aplicar los índices:
- Carga inicial: < 5 segundos para 3000 transacciones
- Consultas de categorías: < 1 segundo
- Navegación entre vistas: Instantánea
