-- Listar recept
SELECT
    RecipeName,
    Description,
    IngredientName,
    Quantity,
    Unit
FROM Recipes INNER JOIN RecipesIngredients
    ON Recipes.Id = RecipesIngredients.RecipeNameId INNER JOIN Ingredients
    ON RecipesIngredients.IngredientId = Ingredients.Id INNER JOIN Units
    ON RecipesIngredients.UnitId = Units.Id;
    --WHERE Recipes.Id = 1;
    --WHERE Recipes.Id = 2;
    --WHERE Recipes.Id = 3;