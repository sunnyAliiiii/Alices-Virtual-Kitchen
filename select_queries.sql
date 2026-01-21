-- Getting List of Ingredients used in Recipe 1
SELECT i.IngredientName, ri.Measurement
FROM recipe_ingredients ri
JOIN ingredients i ON ri.IngredientID = i.IngredientID
WHERE ri.RecipeID = 1;

-- List of recipes from most liked to least liked
SELECT RecipeName, Likes
FROM recipes
ORDER BY Likes DESC;

-- List of the highest rated recipe
SELECT r.RecipeName, AVG(ra.Rating) AS AverageRating
FROM recipes r
JOIN ratings ra ON r.RecipeID = ra.RecipeID
GROUP BY r.RecipeID, r.RecipeName
ORDER BY AverageRating DESC;

-- Most used Ingredients
SELECT i.IngredientName, COUNT(ri.IngredientID) AS UsageCount
FROM recipe_ingredients ri
JOIN ingredients i ON ri.IngredientID = i.IngredientID
GROUP BY i.IngredientName
ORDER BY UsageCount DESC;

-- List of Recipes that use Chicken as an ingredient
SELECT r.*
FROM recipes r
JOIN recipe_ingredients ri ON r.RecipeID = ri.RecipeID
WHERE ri.IngredientID = 1;

-- List of users who liked a recipe with Lemons as an ingredient
SELECT u.*, r.RecipeName
FROM users u
JOIN user_likes ul ON u.UserID = ul.UserID
JOIN recipe_ingredients ri ON ul.RecipeID = ri.RecipeID
JOIN recipes r ON ri.RecipeID = r.RecipeID
WHERE ri.IngredientID = 8;

-- Contributors where their recipe's average rating is above 1.5 stars
SELECT c.*, AVG(ra.Rating) AS avg_rating
FROM contributors c
JOIN recipes r ON r.ContributorID = c.ContributorID
JOIN ratings ra ON r.RecipeID = ra.RecipeID
HAVING AVG(ra.Rating) >= 2;
