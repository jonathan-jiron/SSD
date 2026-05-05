-- ============================================================
-- BLOQUE 6: POBLAR PROVEEDORES, COMPRADORES, VENDEDORES
-- ============================================================

INSERT INTO dimProveedor (ProveedorOrigID, NombreProveedor, CalificacionCredito, EsPreferido, EsActivo)
SELECT BusinessEntityID, Name, CreditRating, PreferredVendorStatus, ActiveFlag
FROM AdventureWorks2025.Purchasing.Vendor;
GO

INSERT INTO dimComprador (CompradorOrigID, NombreComprador, Cargo)
SELECT e.BusinessEntityID, p.FirstName + ' ' + p.LastName, e.JobTitle
FROM AdventureWorks2025.HumanResources.Employee e
JOIN AdventureWorks2025.Person.Person p
    ON e.BusinessEntityID = p.BusinessEntityID;
GO

INSERT INTO dimVendedor (VendedorOrigID, Vendedor, Cargo, PctComision, CuotaVentas)
SELECT
    sp.BusinessEntityID,
    p.FirstName + ISNULL(' ' + p.MiddleName, '') + ' ' + p.LastName,
    e.JobTitle, sp.CommissionPct, sp.SalesQuota
FROM AdventureWorks2025.Sales.SalesPerson sp
JOIN AdventureWorks2025.HumanResources.Employee e
    ON sp.BusinessEntityID = e.BusinessEntityID
JOIN AdventureWorks2025.Person.Person p
    ON sp.BusinessEntityID = p.BusinessEntityID;
GO

SET IDENTITY_INSERT dimVendedor ON;
INSERT INTO dimVendedor (idVendedor, VendedorOrigID, Vendedor, Cargo, PctComision)
VALUES (0, 0, 'Sin Vendedor (Online)', 'N/A', 0);
SET IDENTITY_INSERT dimVendedor OFF;
GO
