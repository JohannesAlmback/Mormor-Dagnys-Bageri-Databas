-- Listar inköp
SELECT
    OrderId,
    SupplierName,
    OrderDate,
    Quantity AS 'Kilogram',
    OrderIngredients.Price,
    ItemNumber,
    IngredientName,
    ROUND(Quantity * OrderIngredients.Price) AS 'SUM'
FROM SalesOrders INNER JOIN OrderIngredients
    ON SalesOrders.Id = OrderIngredients.OrderId INNER JOIN Ingredients
    ON OrderIngredients.IngredientId = Ingredients.Id INNER JOIN IngredientsSuppliers
    ON Ingredients.Id = IngredientsSuppliers.IngredientId INNER JOIN Suppliers
    ON IngredientsSuppliers.SupplierId = Suppliers.Id;
--WHERE OrderId = 1;
--WHERE OrderId = 2;
--WHERE OrderId = 3;

-- Listar enbart hur mycket som köpts in och när
SELECT
    OrderDate,
    Quantity AS 'Kilograms',
    ItemNumber,
    IngredientName
FROM SalesOrders INNER JOIN OrderIngredients
    ON SalesOrders.Id = OrderIngredients.OrderId INNER JOIN Ingredients
    ON OrderIngredients.IngredientId = Ingredients.Id;