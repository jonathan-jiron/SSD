USE Produccion2026;
GO

DECLARE @f    DATE = '2010-01-01';
DECLARE @fFin DATE = '2026-12-31';

WHILE @f <= @fFin
BEGIN
    INSERT INTO dimTiempo (idTiempo, FechaCompleta, Anio, Semestre, Trimestre, NombreMes, NumeroMes, DiaSemana)
    VALUES (
        CONVERT(INT, FORMAT(@f, 'yyyyMMdd')),
        @f,
        YEAR(@f),
        CASE WHEN MONTH(@f) <= 6 THEN 1 ELSE 2 END,
        DATEPART(QUARTER, @f),
        DATENAME(MONTH, @f),
        MONTH(@f),
        DATENAME(WEEKDAY, @f)
    );
    SET @f = DATEADD(DAY, 1, @f);
END;
GO