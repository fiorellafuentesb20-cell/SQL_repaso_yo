# SQL\_repaso\_yo

repaso de sql con regustro de ventas





ase 1: Preparación e Ingesta Cruda (Staging)



1\. Conversión de formato: Se exportó el archivo original de Excel (.xlsx) a CSV UTF-8 para evitar conflictos de drivers de Office y conservar caracteres especiales (tildes en Perú, Electrónica).

2\. Creación de tabla en modo texto (VARCHAR): En lugar de forzar tipos numéricos o de fecha desde el inicio, se creó la tabla Ventas con columnas VARCHAR para evitar el rechazo masivo de filas durante la carga.

3\. Carga masiva (BULK INSERT): Se importaron todos los registros del año 2024 en una sola ejecución usando punto y coma (;) como delimitador y CODEPAGE = '65001' para codificación UTF-8





|Error 2714: There is already an object named 'Ventas'|Al re-ejecutar el script de creación, la tabla ya existía de un intento previo.|Uso de DROP TABLE IF EXISTS Ventas; al inicio del script para garantizar idempotencia (poder correr el script varias veces sin fallos).|
|-|-|-|
|Error 4861 (Código 123 y 3): Cannot bulk load / file could not be opened|Uso de comillas dobles ("") al copiar la ruta desde Windows y diferencia entre Desktop y Escritorio.|Estandarización de ruta con comillas simples ('C:\\Users\\PC\\Escritorio\\...').|
|Error 4864: Bulk load data conversion error (Fecha\_venta)|Excel en configuración regional de Latinoamérica guarda los CSV separados por punto y coma (;) y cambia el formato de fecha a dd/mm/yyyy.|Cambio de FIELDTERMINATOR = ';' y uso de SET DATEFORMAT dmy; antes de convertir las fechas.|
|Error 245: Conversion failed converting ' S/19,383.54 ' to numeric|Excel exportó el formato moneda con el prefijo S/, comas de miles (,) y espacios en blanco|Limpieza previa mediante TRIM(REPLACE(REPLACE(columna, 'S/', ''), ',', '')) usando UPDATE.|
|Error 8115: Arithmetic overflow error converting varchar to numeric|En las ventas con cantidad 0, el formato contabilidad de Excel exportó un guion (-) acompañado de un salto de línea oculto (CHAR(13) / \\r) al final de la última columna.|Diagnóstico exacto con TRY\_CAST(... AS DECIMAL) IS NULL, limpieza de caracteres invisibles con REPLACE(..., CHAR(13), '') y reemplazo de LIKE '%-%' por '0'|
||||











Fase 3: Estandarización y Auditoría Final



• Tipado fuerte (ALTER TABLE): Una vez limpios los textos, se transformaron las columnas a sus tipos óptimos para análisis y ahorro de memoria: DATE, INT y DECIMAL(10, 2) / DECIMAL(12, 2).

• Hallazgo inicial de calidad de datos: Al filtrar los registros anómalos con TRY\_CAST, se detectó que todas las transacciones registradas con cantidad 0 y guion - pertenecían a una misma vendedora (Adaline Cox), un insight clave para reportar al área comercial o de sistemas.

