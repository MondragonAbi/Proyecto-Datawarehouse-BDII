--DimPaís
SELECT CountryRegionCode AS IdPais, Name AS NombrePais FROM Person.CountryRegion;

--DimProvincia
SELECT StateProvinceID AS IdProvincia, Name AS NombreProvincia, CountryRegionCode AS IdPais FROM Person.StateProvince;

--DimCliente
SELECT c.CustomerID AS IdCliente,s.Name AS NombreCliente, MIN(a.StateProvinceID) AS IdProvincia FROM Sales.Customer c JOIN Sales.Store s ON c.StoreID = s.BusinessEntityID JOIN Person.BusinessEntityAddress bea ON bea.BusinessEntityID = s.BusinessEntityID JOIN Person.Address a ON bea.AddressID = a.AddressID GROUP BY c.CustomerID, s.Name UNION SELECT c.CustomerID AS IdCliente,p.FirstName + ' ' + p.LastName AS NombreCliente,MIN(a.StateProvinceID) AS IdProvincia FROM Sales.Customer c JOIN Person.Person p ON c.PersonID = p.BusinessEntityID JOIN Person.BusinessEntityAddress bea ON bea.BusinessEntityID = p.BusinessEntityID JOIN Person.Address a ON bea.AddressID = a.AddressID GROUP BY c.CustomerID, p.FirstName, p.LastName;

--DimCategoría de Producto
SELECT ProductCategoryID AS IdCategoria, Name AS NombreCategoria FROM Production.ProductCategory;

--DimSubcategoría de Producto
SELECT ProductSubcategoryID AS IdSubcategoria, Name AS NombreSubcategoria, ProductCategoryID AS IdCategoria FROM Production.ProductSubcategory;

--DimProducto
SELECT ProductId AS IdProducto, Name AS NombreProducto, ProductSubcategoryID AS IdSubcategoria, ListPrice AS PrecioUnitario FROM Production.Product WHERE ListPrice > 0;

--DimCanal de Venta
SELECT DISTINCT CASE WHEN OnlineOrderFlag = 1 THEN 'Online' ELSE 'Tienda' END AS Canal FROM Sales.SalesOrderHeader;

--DimMétodo de Envío 
SELECT ShipMethodID AS IdMetodoEnvio, Name AS NombreMetodo FROM Purchasing.ShipMethod;

--DimTiempo
SELECT CONVERT(DATE, OrderDate) AS IdTiempo, DATEPART(DAY, OrderDate) AS Dia, DATEPART(MONTH, OrderDate) AS Mes, DATENAME(MONTH, OrderDate) AS NombreMes, DATEPART(QUARTER, OrderDate) AS Trimestre, DATEPART(YEAR, OrderDate) AS Anio FROM Sales.SalesOrderHeader GROUP BY CONVERT(DATE, OrderDate), DATEPART(DAY, OrderDate), DATEPART(MONTH, OrderDate), DATENAME(MONTH, OrderDate), DATEPART(QUARTER, OrderDate), DATEPART(YEAR, OrderDate);

--DimVendedor
SELECT	p.BusinessEntityID AS IdVendedor, p.FirstName + ' ' + p.LastName AS NombreVendedor FROM	Person.Person p JOIN Sales.SalesPerson sp ON sp.BusinessEntityID = p.BusinessEntityID;

--DimTabla de Hechos 
SELECT sod.SalesOrderDetailID AS IdVenta, CONVERT(DATE, soh.OrderDate) AS IdTiempo, soh.CustomerID AS IdCliente, sod.ProductID AS IdProducto, soh.SalesPersonID AS IdVendedor, soh.ShipMethodID AS IdMetodoEnvio, CASE WHEN soh.OnlineOrderFlag = 1 THEN 1 ELSE 2 END AS IdCanal, soh.TotalDue AS MontoVenta, sod.OrderQty AS CantidadVendida FROM Sales.SalesOrderHeader soh JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID;
