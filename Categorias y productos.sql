-- ============================================================
-- BLOQUE 5: POBLAR CATEGORÍAS Y PRODUCTOS
-- ============================================================

INSERT INTO dimCategoria (Categoria, SubCategoria, idCategoriaOrig, idSubCategoriaOrig)
SELECT pc.Name, psc.Name, pc.ProductCategoryID, psc.ProductSubcategoryID
FROM AdventureWorks2025.Production.ProductSubcategory psc
JOIN AdventureWorks2025.Production.ProductCategory pc
    ON psc.ProductCategoryID = pc.ProductCategoryID;
GO

INSERT INTO dimProducto (ProductoOrigID, Producto, CodigoProducto, Color,
    PrecioLista, CostoEstandar, FechaFinVenta, FechaDescontinuado,
    EsFabricado, EsBienTerminado, idCategoria)
SELECT
    p.ProductID, p.Name, p.ProductNumber, p.Color,
    p.ListPrice, p.StandardCost, p.SellEndDate, p.DiscontinuedDate,
    p.MakeFlag, p.FinishedGoodsFlag,
    dc.idCategoria
FROM AdventureWorks2025.Production.Product p
LEFT JOIN AdventureWorks2025.Production.ProductSubcategory psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN dimCategoria dc
    ON psc.ProductSubcategoryID = dc.idSubCategoriaOrig;
GO