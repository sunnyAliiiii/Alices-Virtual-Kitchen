-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 05, 2025 at 03:25 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `test`
--

-- --------------------------------------------------------

--
-- Table structure for table `contributors`
--

CREATE TABLE `contributors` (
  `ContributorID` smallint(11) NOT NULL,
  `Firstname` text NOT NULL,
  `Lastname` text NOT NULL,
  `ContEmail` tinytext NOT NULL COMMENT 'Contributor''s Email',
  `ContBio` text NOT NULL COMMENT 'About the contributer'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contributors`
--

INSERT INTO `contributors` (`ContributorID`, `Firstname`, `Lastname`, `ContEmail`, `ContBio`) VALUES
(1, 'Alice', 'Hicks', '240153885@aston.ac.uk', 'Hello, I am Alice and I have been running a cookery for over 5 years.\r\n\r\nMy cookery was set up in 1982 by my grandparents, and my parents took over in 2000.'),
(2, 'Jon', 'Johnson', 'jonjohnson@yahoo.com', 'I make nice recipies.');

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `IngredientID` smallint(6) NOT NULL,
  `IngredientName` tinytext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`IngredientID`, `IngredientName`) VALUES
(1, 'Chicken'),
(2, 'Steak'),
(3, 'Cooking Oil'),
(4, 'Ground Chilli'),
(5, 'Sea Salt'),
(6, 'Black Pepper'),
(7, 'Herbs de Provence'),
(8, 'Lemon'),
(9, 'Potatoes'),
(10, 'Cajun');

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

CREATE TABLE `ratings` (
  `RatingID` int(11) NOT NULL,
  `RecipeID` smallint(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `Rating` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ratings`
--

INSERT INTO `ratings` (`RatingID`, `RecipeID`, `UserID`, `Rating`) VALUES
(1, 1, 2, 0),
(2, 2, 2, 5),
(3, 3, 2, 0),
(4, 4, 2, 0),
(5, 3, 1, 3),
(6, 5, 2, 5),
(7, 5, 1, 0),
(8, 1, 1, 4),
(9, 6, 1, 3),
(10, 6, 2, 0),
(11, 7, 2, 0),
(12, 7, 1, 1),
(13, 2, 1, 4),
(14, 3, 1, 3);

-- --------------------------------------------------------

--
-- Table structure for table `recipes`
--

CREATE TABLE `recipes` (
  `RecipeID` smallint(6) NOT NULL,
  `ContributorID` smallint(6) NOT NULL COMMENT 'ID of the creator',
  `RecipeName` text NOT NULL,
  `Description` mediumtext NOT NULL,
  `Cuisine_Type` text NOT NULL COMMENT 'British, Chinese, Italian, etc',
  `Difficulty_Level` tinytext NOT NULL COMMENT 'Beginner, Amature, Expert',
  `PrepTime` int(11) NOT NULL COMMENT 'Minutes',
  `CookTime` int(11) NOT NULL COMMENT 'Minutes',
  `Likes` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipes`
--

INSERT INTO `recipes` (`RecipeID`, `ContributorID`, `RecipeName`, `Description`, `Cuisine_Type`, `Difficulty_Level`, `PrepTime`, `CookTime`, `Likes`) VALUES
(1, 1, 'Roast Chicken', 'Perfectly baked chicken breasts that are juicy, tender, easy, and super flavorful! This is a recipe everyone should know how to master.', 'British', 'Beginner', 10, 23, 55),
(2, 2, 'Peppered Lemon Chicken', 'Juicy Lemon Breasts perfectly seasoned for a sensational taste. Simple, quick and easy to make: perfect for cooking beginner.', 'Mediterranean', 'Amature', 10, 15, 89),
(3, 1, 'Pan Fried Steak', 'The Best Medium-Rare Steak Around: The Perfect Balance of Cow Juice, Flavor, and Tenderness. This recipe is ideal for beginners and experts a like.\r\n\r\n', 'British', 'Expert', 5, 15, 42),
(4, 2, 'Cajun Chicken', 'Cajun chicken is a flavorful and spicy dish inspired by Cajun cuisine, known for its bold seasonings and hearty flavors.', 'South American', 'Beginner', 5, 30, 22),
(5, 1, 'Lemon drizzle cake', 'Its difficult not to demolish this classic lemon drizzle in just one sitting, so why not make two at once?', 'British', 'Expert', 15, 45, 25),
(6, 1, 'Honey Chicken', 'Rustle up this family-friendly honey chicken, flavoured with garlic, soy sauce, lemon and ginger, in 30 minutes. Serve with rice and broccoli for a filling meal', 'Australian-Chinese', 'Beginner', 15, 15, 45),
(7, 2, 'Super-quick Stake Curry', 'A low fat stake curry thats ready in a flash', 'Brtish', 'Beginner', 7, 15, 12);

-- --------------------------------------------------------

--
-- Table structure for table `recipe_ingredients`
--

CREATE TABLE `recipe_ingredients` (
  `RecipeID` smallint(11) NOT NULL,
  `IngredientID` smallint(11) NOT NULL,
  `Measurement` text NOT NULL COMMENT '1l, 500g, 1 breast, etc'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipe_ingredients`
--

INSERT INTO `recipe_ingredients` (`RecipeID`, `IngredientID`, `Measurement`) VALUES
(1, 1, '1 Breast'),
(1, 3, 'Light Drizzle'),
(1, 5, 'Dash'),
(1, 6, 'Dash'),
(2, 1, '1 Breast'),
(2, 5, 'Dash'),
(2, 6, 'Dash'),
(2, 8, '1 Lemon'),
(2, 7, 'Hearty Covering'),
(2, 4, '1 Pinch'),
(3, 2, '1 Fillet'),
(3, 5, 'Dash'),
(3, 6, 'Dash'),
(3, 9, '5 Medium Potatoes'),
(3, 3, '2 Hefty Drizzles'),
(4, 1, '1 Breast'),
(4, 10, 'Light Covering'),
(5, 8, '1.5 Lemons'),
(6, 1, '2 Breasts'),
(7, 2, '1 Fillet');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `UserID` int(11) NOT NULL,
  `Username` tinytext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`UserID`, `Username`) VALUES
(1, 'bigChief250'),
(2, 'Xx_lemonlicker_xX');

-- --------------------------------------------------------

--
-- Table structure for table `user_likes`
--

CREATE TABLE `user_likes` (
  `UserID` int(11) NOT NULL,
  `RecipeID` smallint(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_likes`
--

INSERT INTO `user_likes` (`UserID`, `RecipeID`) VALUES
(1, 3),
(2, 1),
(2, 4),
(1, 1),
(2, 3),
(2, 2),
(1, 6),
(2, 6);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contributors`
--
ALTER TABLE `contributors`
  ADD PRIMARY KEY (`ContributorID`),
  ADD UNIQUE KEY `ContributorID` (`ContributorID`);

--
-- Indexes for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`IngredientID`),
  ADD UNIQUE KEY `IngredientName` (`IngredientName`) USING HASH;

--
-- Indexes for table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`RatingID`),
  ADD UNIQUE KEY `RatingID` (`RatingID`),
  ADD KEY `ra_UserIDs` (`UserID`),
  ADD KEY `ra_recipeIDs` (`RecipeID`);

--
-- Indexes for table `recipes`
--
ALTER TABLE `recipes`
  ADD PRIMARY KEY (`RecipeID`),
  ADD UNIQUE KEY `RecipeID` (`RecipeID`),
  ADD UNIQUE KEY `RecipeName` (`RecipeName`) USING HASH,
  ADD KEY `ContributorIDs` (`ContributorID`);

--
-- Indexes for table `recipe_ingredients`
--
ALTER TABLE `recipe_ingredients`
  ADD KEY `ri_ingredientsIDs` (`IngredientID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `Username` (`Username`) USING HASH;

--
-- Indexes for table `user_likes`
--
ALTER TABLE `user_likes`
  ADD KEY `ul_RecipeIDs` (`RecipeID`),
  ADD KEY `ul_UserIDs` (`UserID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ra_UserIDs` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`),
  ADD CONSTRAINT `ra_recipeIDs` FOREIGN KEY (`RecipeID`) REFERENCES `recipes` (`RecipeID`);

--
-- Constraints for table `recipes`
--
ALTER TABLE `recipes`
  ADD CONSTRAINT `ContributorIDs` FOREIGN KEY (`ContributorID`) REFERENCES `contributors` (`ContributorID`);

--
-- Constraints for table `recipe_ingredients`
--
ALTER TABLE `recipe_ingredients`
  ADD CONSTRAINT `ri_ingredientsIDs` FOREIGN KEY (`IngredientID`) REFERENCES `ingredients` (`IngredientID`) ON UPDATE NO ACTION;

--
-- Constraints for table `user_likes`
--
ALTER TABLE `user_likes`
  ADD CONSTRAINT `ul_RecipeIDs` FOREIGN KEY (`RecipeID`) REFERENCES `recipes` (`RecipeID`),
  ADD CONSTRAINT `ul_UserIDs` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
