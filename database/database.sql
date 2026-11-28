-- Ejecutar completo en SQL Server Management Studio con una cuenta autorizada.
USE master;
GO
IF DB_ID(N'crud_registrar_libros') IS NULL
    EXEC(N'CREATE DATABASE crud_registrar_libros');
GO
USE crud_registrar_libros;
GO
IF OBJECT_ID(N'dbo.libros', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.libros (
        id INT IDENTITY(1,1) CONSTRAINT PK_libros PRIMARY KEY,
        titulo NVARCHAR(150) NOT NULL,
        autor NVARCHAR(100) NOT NULL,
        genero NVARCHAR(60) NULL,
        anio_publicacion INT NULL,
        creado_en DATETIME2 NOT NULL CONSTRAINT DF_libros_creado DEFAULT SYSDATETIME(),
        CONSTRAINT CK_libros_titulo CHECK (LEN(LTRIM(RTRIM(titulo))) > 0),
        CONSTRAINT CK_libros_autor CHECK (LEN(LTRIM(RTRIM(autor))) > 0),
        CONSTRAINT CK_libros_anio CHECK (anio_publicacion IS NULL OR anio_publicacion BETWEEN 1 AND 9999)
    );
    INSERT INTO dbo.libros (titulo, autor, genero, anio_publicacion) VALUES
    (N'El principito', N'Antoine de Saint-Exupéry', N'Fábula', 1943),
    (N'Cien años de soledad', N'Gabriel García Márquez', N'Novela', 1967),
    (N'La mañosa', N'Juan Bosch', N'Novela', 1936);
END;
GO
