USE Practica_Analista;
GO

-- 1. Si la tabla ya existe, la borramos para empezar en limpio
DROP TABLE IF EXISTS Ventas;
GO



-- 1. Creamos la tabla recibiendo todo como texto para evitar rechazos
CREATE TABLE Ventas (
    Fecha_venta VARCHAR(50),
    Producto VARCHAR(50),
    Procedencia VARCHAR(50),
    Categoria VARCHAR(50),
    Vendedor VARCHAR(100),
    Precio_Unitario VARCHAR(50),
    Cantidad_vendida VARCHAR(50),
    Total_cobrado VARCHAR(50)
);
GO

-- 2. Cargamos con punto y coma (';'), que es el estándar de Excel en español
BULK INSERT Ventas
FROM 'C:\Users\PC\Escritorio\2026_12\SQL_proyecto\SQL_repaso_yo\Registro de ventas_csv.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ';', -- Si te dice error de truncamiento, cámbialo a ','
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);
GO

-- 3. Vemos cómo subió exactamente
SELECT TOP 10 * FROM Ventas;
