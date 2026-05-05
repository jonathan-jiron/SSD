INSERT INTO dimEstadoOrden (DescripcionEstado, CodigoOriginal) VALUES
('Pendiente', 1),
('Aprobada',  2),
('Rechazada', 3),
('Cancelada', 4);
GO

INSERT INTO dimCanal (idCanal, NombreCanal) VALUES
(0, 'Tienda Física'),
(1, 'Online');
GO

SET IDENTITY_INSERT dimRazonFallo ON;
INSERT INTO dimRazonFallo (idRazonFallo, RazonFallo, idRazonOriginal)
VALUES (0, 'Sin Fallo', 0);
SET IDENTITY_INSERT dimRazonFallo OFF;
GO

INSERT INTO dimRazonFallo (RazonFallo, idRazonOriginal)
SELECT Name, ScrapReasonID
FROM AdventureWorks2025.Production.ScrapReason;
GO