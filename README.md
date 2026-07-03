# Proyecto ETL UTVT - SSIS, SQL Server y Git

## Descripción
Este proyecto es una solución ETL (Extracción, Transformación y Carga) para la empresa Comercializadora UTVT S.A. de C.V.
El proceso toma archivos CSV provenientes de distintos sistemas de ventas, limpia y valida la información, y la carga en un Data Warehouse dimensional llamado `DWUTVTVentas`.

## Arquitectura
* **Origen:** Archivos CSV (Clientes.csv, Productos.csv, Ventas.csv).
* **Herramienta ETL:** SQL Server Integration Services (SSIS).
* **Destino:** Base de datos SQL Server (`DWUTVTVentas`).
* **Control de Versiones:** Git y GitHub.

## Flujo del Proceso
1. Validación de existencia de archivos CSV.
2. Carga, limpieza y conversión de Clientes (Dimensión).
3. Carga y validación de Productos (Dimensión).
4. Carga, validación y cálculos para Ventas (Tabla de Hechos).
5. Registro de errores en tabla de log y archivo CSV.
6. Automatización: Mover archivos procesados y compresión mediante PowerShell.

## Ejecución
1. Configurar la cadena de conexión en el Connection Manager `DWUTVTVentas` hacia su instancia de SQL Server.
2. Configurar las variables del paquete `CargaVentas.dtsx` con las rutas locales (`RutaEntrada`, `RutaProcesados`, `RutaErrores`).
3. Ejecutar el paquete.
