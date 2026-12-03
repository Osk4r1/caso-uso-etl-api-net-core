USE [PRUEBA_CASO];
GO

CREATE TABLE dbo.ETL_LOGS (
    id_log INT IDENTITY(1,1) PRIMARY KEY,
    nombre_proceso VARCHAR(150) NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NULL,
    cantidad_registros INT DEFAULT 0,
    estado VARCHAR(20) NOT NULL,
    log VARCHAR(MAX) NULL
);

