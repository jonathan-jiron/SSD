-- ============================================================
-- BLOQUE 7: POBLAR TERRITORIOS, OFERTAS, CLIENTES
-- ============================================================

INSERT INTO dimTerritorio (TerritoryOrigID, Territorio, GrupoRegional, Pais, Estado)
SELECT DISTINCT
    st.TerritoryID, st.Name, st.[Group], cr.Name, sp.Name
FROM AdventureWorks2025.Sales.SalesTerritory st
LEFT JOIN AdventureWorks2025.Person.StateProvince sp
    ON sp.TerritoryID = st.TerritoryID
LEFT JOIN AdventureWorks2025.Person.CountryRegion cr
    ON sp.CountryRegionCode = cr.CountryRegionCode;
GO

INSERT INTO dimOferta (OfertaOrigID, DescripcionOferta, TipoOferta, CategoriaOferta, PctDescuento, FechaInicio, FechaFin)
SELECT SpecialOfferID, Description, Type, Category, DiscountPct, StartDate, EndDate
FROM AdventureWorks2025.Sales.SpecialOffer;
GO

INSERT INTO dimCliente (ClienteOrigID, NombreCompleto, TipoPersona, EsTiendaB2B, Ciudad, Estado, Pais)
SELECT
    c.CustomerID,
    ISNULL(p.FirstName + ' ' + p.LastName, ISNULL(s.Name, 'Desconocido')),
    ISNULL(p.PersonType, 'SC'),
    CASE WHEN c.StoreID IS NOT NULL THEN 1 ELSE 0 END,
    a.City, sp.Name, cr.Name
FROM AdventureWorks2025.Sales.Customer c
LEFT JOIN AdventureWorks2025.Person.Person p
    ON c.PersonID = p.BusinessEntityID
LEFT JOIN AdventureWorks2025.Sales.Store s
    ON c.StoreID = s.BusinessEntityID
LEFT JOIN AdventureWorks2025.Person.BusinessEntityAddress bea
    ON c.PersonID = bea.BusinessEntityID
LEFT JOIN AdventureWorks2025.Person.Address a
    ON bea.AddressID = a.AddressID
LEFT JOIN AdventureWorks2025.Person.StateProvince sp
    ON a.StateProvinceID = sp.StateProvinceID
LEFT JOIN AdventureWorks2025.Person.CountryRegion cr
    ON sp.CountryRegionCode = cr.CountryRegionCode;
GO