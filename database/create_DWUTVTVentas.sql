USE master;
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'DWUTVTVentas')
BEGIN
    CREATE DATABASE DWUTVTVentas;
END
GO

USE DWUTVTVentas;
GO

-- 4.1 DimCliente
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DimCliente]') AND type in (N'U'))
BEGIN
    CREATE TABLE DimCliente (
        IdClienteSK INT IDENTITY(1,1) PRIMARY KEY,
        IdClienteOrigen INT NOT NULL,
        Nombre VARCHAR(100) NOT NULL,
        Apellido VARCHAR(100) NOT NULL,
        Correo VARCHAR(150) NULL,
        Telefono VARCHAR(20) NULL,
        Ciudad VARCHAR(100) NULL,
        Estado VARCHAR(100) NULL,
        Pais VARCHAR(100) NULL,
        FechaRegistro DATE NULL,
        FechaCarga DATETIME NOT NULL DEFAULT GETDATE()
    );
END
GO

-- 4.2 DimProducto
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DimProducto]') AND type in (N'U'))
BEGIN
    CREATE TABLE DimProducto (
        IdProductoSK INT IDENTITY(1,1) PRIMARY KEY,
        IdProductoOrigen INT NOT NULL,
        NombreProducto VARCHAR(150) NOT NULL,
        Categoria VARCHAR(100) NOT NULL,
        Precio DECIMAL(12,2) NOT NULL,
        Costo DECIMAL(12,2) NOT NULL,
        FechaCarga DATETIME NOT NULL DEFAULT GETDATE()
    );
END
GO

-- 4.3 FactVentas
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[FactVentas]') AND type in (N'U'))
BEGIN
    CREATE TABLE FactVentas (
        IdVentaSK INT IDENTITY(1,1) PRIMARY KEY,
        IdVentaOrigen INT NOT NULL,
        IdClienteSK INT NOT NULL FOREIGN KEY REFERENCES DimCliente(IdClienteSK),
        IdProductoSK INT NOT NULL FOREIGN KEY REFERENCES DimProducto(IdProductoSK),
        Cantidad INT NOT NULL,
        PrecioUnitario DECIMAL(12,2) NOT NULL,
        Subtotal DECIMAL(12,2) NOT NULL,
        IVA DECIMAL(12,2) NOT NULL,
        Total DECIMAL(12,2) NOT NULL,
        FechaVenta DATE NOT NULL,
        Sucursal VARCHAR(100) NULL,
        FechaCarga DATETIME NOT NULL DEFAULT GETDATE()
    );
END
GO

-- 4.4 LogErrores
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[LogErrores]') AND type in (N'U'))
BEGIN
    CREATE TABLE LogErrores (
        IdError INT IDENTITY(1,1) PRIMARY KEY,
        NombrePaquete VARCHAR(100) NOT NULL,
        NombreFlujo VARCHAR(100) NOT NULL,
        ArchivoOrigen VARCHAR(150) NOT NULL,
        FilaOrigen VARCHAR(MAX) NULL,
        DescripcionError VARCHAR(500) NOT NULL,
        FechaError DATETIME NOT NULL DEFAULT GETDATE()
    );
END
GO

-- 4.5 LogProceso
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[LogProceso]') AND type in (N'U'))
BEGIN
    CREATE TABLE LogProceso (
        IdProceso INT IDENTITY(1,1) PRIMARY KEY,
        NombrePaquete VARCHAR(100) NOT NULL,
        FechaInicio DATETIME NOT NULL,
        FechaFin DATETIME NULL,
        DuracionSegundos INT NULL,
        TotalLeidos INT NULL,
        TotalInsertados INT NULL,
        TotalErrores INT NULL,
        Estatus VARCHAR(50) NOT NULL,
        Mensaje VARCHAR(500) NULL
    );
END
GO
