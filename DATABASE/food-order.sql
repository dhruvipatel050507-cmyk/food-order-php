-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 18, 2026 at 10:06 AM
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
-- Database: `food-order`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`id`, `full_name`, `username`, `password`) VALUES
(12, 'Administrator', 'admin', '21232f297a57a5a743894a0e4a801fc3'),
(13, 'Jaison E Mathew', 'jaison', '5f4dcc3b5aa765d61d8327deb882cf99'),
(14, 'Varghese Babu', 'password', '5f4dcc3b5aa765d61d8327deb882cf99');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_category`
--

CREATE TABLE `tbl_category` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(100) NOT NULL,
  `image_name` varchar(255) NOT NULL,
  `featured` varchar(10) NOT NULL,
  `active` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_category`
--

INSERT INTO `tbl_category` (`id`, `title`, `image_name`, `featured`, `active`) VALUES
(4, 'Pizza', 'Food_Category_790.jpg', 'No', 'Yes'),
(5, 'Burger', 'Food_Category_344.jpg', 'No', 'Yes'),
(10, 'Chinese', 'Food_Category_697.jpg', 'Yes', 'Yes'),
(12, 'Indian', 'Food_Category_333.jpg', 'Yes', 'Yes'),
(13, 'Dessert', 'Food_Category_751.jpg', 'No', 'Yes'),
(14, 'South Indian', 'Food_Category_746.jpg', 'No', 'Yes');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_food`
--

CREATE TABLE `tbl_food` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_name` varchar(255) NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `featured` varchar(10) NOT NULL,
  `active` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_food`
--

INSERT INTO `tbl_food` (`id`, `title`, `description`, `price`, `image_name`, `category_id`, `featured`, `active`) VALUES
(5, 'Smoky BBQ Pizza', 'Best Firewood Pizza in Town made with thin cheese', 525.00, 'Food-Name-8298.jpg', 4, 'No', 'Yes'),
(16, 'Classic Paneer Pizza', 'Multigrain base, yumm paneer tikka with thin crust', 308.00, 'Food-Name-5931.jpg', 4, 'No', 'Yes'),
(22, 'Desi Spice Khichdi Box', 'Special Chef-curated Khichdi bowls that will take you on Great Indian spice tour', 229.00, 'Food-Name-1329.jpg', 12, 'No', 'Yes'),
(27, 'Kadai Paneer', 'Delicious Indian delicacy made of paneer, thick gravy of cream', 157.00, 'Food-Name-2376.jpg', 12, 'No', 'Yes'),
(30, 'Chilli Gobi', 'A deliciously aromatic dish with deep-fried cauliflower', 122.00, 'Food-Name-6250.jpg', 10, 'No', 'Yes'),
(35, 'Caramel Topped Icecream', 'Caramel topped – Rich and creamy delight finished with a smooth, golden layer of sweet caramel ?✨\r\n', 355.00, 'Food-Name-2540.jpg', 13, 'Yes', 'Yes'),
(36, 'Chocalate Cake', 'Chocolate cake – Moist, fluffy cake layered with rich, velvety chocolate for a truly indulgent treat ??\r\n', 750.00, 'Food-Name-7709.jpg', 13, 'No', 'Yes'),
(37, 'Chocalate Icecream Shake', 'Chocolate ice cream shake – Thick, creamy, and blended with rich chocolate ice cream for a chilled, indulgent delight ??✨\r\n', 290.00, 'Food-Name-4077.jpg', 13, 'No', 'Yes'),
(38, 'Icecream Sandwich Cake', 'Ice cream sandwich cake – Layers of creamy ice cream and soft cake pressed together for a cool, dreamy dessert delight ??✨\r\n', 450.00, 'Food-Name-4604.jpg', 13, 'No', 'Yes'),
(39, 'Turtle Icecream', 'Turtle ice cream – Creamy vanilla swirled with rich caramel, chocolate fudge, and crunchy nuts for a sweet, nutty delight ???✨\r\n', 550.00, 'Food-Name-4509.jpg', 13, 'Yes', 'Yes'),
(40, 'Tiramisu Sundey Icecream', 'Tiramisu sundae ice cream – Creamy coffee-flavored indulgence layered with chocolate, caramel, and a dreamy tiramisu twist ?☕?✨\r\n', 450.00, 'Food-Name-1586.jpg', 13, 'No', 'Yes'),
(41, 'Paper Dosa', 'Paper dosa – Ultra-thin, crispy South Indian crepe served golden and crunchy with chutney and sambar ?✨\r\n', 150.00, 'Food-Name-8256.webp', 14, 'No', 'Yes'),
(42, 'Medu Vada', 'Medu vada – Crispy golden lentil doughnuts, soft inside and served hot with chutney and sambar ?✨\r\n', 170.00, 'Food-Name-8664.jpg', 14, 'No', 'Yes'),
(43, 'Idli Sambhar', 'Idli sambar – Soft, fluffy steamed rice cakes served with hot, flavorful lentil sambar and chutney ??✨\r\n', 210.00, 'Food-Name-1641.jpg', 14, 'No', 'Yes'),
(44, 'Tomato-Basil Pizza', 'Tomato basil pizza – Fresh tomatoes and fragrant basil layered over melted cheese on a crispy, golden crust ???✨\r\n', 500.00, 'Food-Name-1686.jpg', 4, 'Yes', 'Yes'),
(45, 'Veggie Pizza', 'Veggie pizza – Loaded with fresh, colorful vegetables and melted cheese on a perfectly baked crispy crust ????✨\r\n', 350.00, 'Food-Name-5771.jpg', 4, 'No', 'Yes'),
(46, 'Tandoori Pizza', 'Tandoori pizza – Smoky tandoori flavors topped with spiced veggies and melted cheese on a crispy crust ???️✨\r\n', 300.00, 'Food-Name-4291.jpg', 4, 'No', 'Yes'),
(47, 'Pepperoni Pizza', 'Pepperoni pizza – Classic favorite topped with spicy pepperoni slices and gooey melted cheese on a crispy crust ???✨\r\n', 460.00, 'Food-Name-1273.jpg', 4, 'No', 'Yes'),
(48, 'Red Onion and Oregano Pizza', 'Red onion and oregano pizza – Thinly sliced red onions and aromatic oregano over melted cheese on a crispy golden crust ???✨\r\n', 620.00, 'Food-Name-7935.jpg', 4, 'Yes', 'No'),
(49, 'Spicy Panner Burger', 'Spicy paneer burger – Juicy, flavorful paneer patty packed with bold spices, layered in a soft bun for a fiery bite ??️?✨\r\n', 150.00, 'Food-Name-1825.jpg', 5, 'No', 'Yes'),
(50, 'Double Tikki Burger', 'Double tikki burger – Two crispy, flavorful patties stacked high with fresh veggies and sauces in a soft bun ???✨\r\n', 270.00, 'Food-Name-7338.jpg', 5, 'No', 'Yes'),
(51, 'Cheesy Burger', 'Cheesy burger – Juicy patty loaded with melted, gooey cheese in a soft toasted bun for a mouthwatering bite ??✨\r\n', 260.00, 'Food-Name-4700.jpg', 5, 'No', 'Yes'),
(52, 'Cheese Valcano', 'Cheese volcano – Soft bun bursting with molten, gooey cheese for an irresistibly cheesy explosion ??✨\r\n', 370.00, 'Food-Name-5941.jpg', 5, 'No', 'Yes'),
(53, 'Aloo-tikki Burger', 'Aloo tikki burger – Crispy spiced potato patty layered with fresh veggies and tangy sauces in a soft bun ??✨\r\n', 110.00, 'Food-Name-2136.jpg', 5, 'No', 'Yes'),
(54, 'Bhaji Pav', 'Bhaji pav – Spicy, buttery mashed vegetable curry served hot with soft, toasted pav buns ???✨\r\n', 250.00, 'Food-Name-7805.jpg', 12, 'No', 'Yes'),
(55, 'Bhajiya', 'Bhajiya – Crispy, golden fritters fried to perfection, perfect with chutney and a hot cup of tea ?️?✨\r\n', 150.00, 'Food-Name-3325.jpg', 12, 'No', 'Yes'),
(56, 'Chole Bhature', 'Chole bhature – Spicy, tangy chickpea curry served with fluffy, deep-fried bhature for a hearty North Indian feast ??✨\r\n', 250.00, 'Food-Name-2602.jpg', 12, 'No', 'Yes'),
(57, 'Chole Kulche', 'Chole kulche – Flavorful, spicy chickpea curry paired with soft, fluffy kulche for a satisfying and comforting meal ??✨\r\n', 120.00, 'Food-Name-814.jpg', 12, 'Yes', 'Yes'),
(58, 'Dal Rice', 'Dal rice – Comforting bowl of steamed rice served with warm, flavorful lentil curry for a simple, wholesome meal ??✨\r\n', 140.00, 'Food-Name-8381.jpg', 12, 'Yes', 'Yes'),
(59, 'Noodles', 'Noodles – Stir-fried to perfection with fresh veggies and savory sauces for a flavorful, satisfying bite ??✨\r\n', 190.00, 'Food-Name-4277.jpg', 10, 'No', 'Yes'),
(60, 'Manchurian', 'Manchurian – Crispy veggie balls tossed in a spicy, tangy Indo-Chinese sauce for a bold, flavorful treat ??✨\r\n', 170.00, 'Food-Name-2532.jpg', 10, 'Yes', 'Yes'),
(61, 'Fried Rice', 'Fried rice – Flavorful rice stir-fried with fresh veggies and savory sauces for a delicious, aromatic delight ??✨\r\n', 150.00, 'Food-Name-5823.jpg', 10, 'No', 'Yes');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_order`
--

CREATE TABLE `tbl_order` (
  `id` int(10) UNSIGNED NOT NULL,
  `food` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_contact` varchar(20) NOT NULL,
  `customer_address` text NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `coupon_code` varchar(50) DEFAULT NULL,
  `status` varchar(50) NOT NULL,
  `order_date` datetime NOT NULL,
  `u_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_order`
--

INSERT INTO `tbl_order` (`id`, `food`, `price`, `qty`, `total`, `customer_name`, `customer_contact`, `customer_address`, `payment_method`, `coupon_code`, `status`, `order_date`, `u_id`) VALUES
(19, 'Desi Spice Khichdi Box', 229.00, 1, 229.00, 'Dhruvi Patel', '1234567801', 'ahmedabad', 'UPI', NULL, 'Ordered', '2026-02-18 10:01:36', 0),
(20, 'Turtle Icecream', 550.00, 1, 550.00, 'richa', '1234567801', 'ahmedabad', 'COD', NULL, 'On Delivery', '2026-02-18 10:03:43', 25);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `customer_name` varchar(150) NOT NULL,
  `customer_email` varchar(150) NOT NULL,
  `customer_contact` bigint(25) NOT NULL,
  `customer_address` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `customer_name`, `customer_email`, `customer_contact`, `customer_address`, `created_at`) VALUES
(6, 'jaison_e_mathew', '$2y$10$d//Ey6eukf3xhnFlHUhrwet/xaTQEmhmjyvEF.MTT1a5NgBbMbhke', 'Jaison E Mathew', 'jaisone.bca2023@saintgits.org', 9526519828, 'Enchakattil Chengannur', '2022-11-12 17:20:06'),
(7, 'febin_binoy', '$2y$10$3.3PY8VemjmGEiYcynAB7uoRrBeAok/Sw3rv2Zo1/.P0bNi66gNbe', 'Febin Binoy', 'febin.bca2023@saintgits.org', 9038394034, 'Febin Villa Chenganassery', '2022-11-12 18:48:54'),
(8, 'varghese_babu', '$2y$10$eF5TxEyY1AS/xuJMurhvferx76E1fRe3ABxzBZQMZtJf4p3J32RRO', 'Varghese Babu', 'varghesebabu@gmail.com', 9284049384, 'Varghese Villa Chengannur', '2022-11-12 19:06:00'),
(12, 'jaison_thomas', '$2y$10$emiUy3AQRP6FMXlEb3lY4urt8jwjzHM.FZK2WZShJDLUpquCqKnAW', 'Jaison Thomas', 'jaisonthomas@gmail.com', 9319392053, 'Jaison Villa ,chengannur', '2022-11-14 21:06:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_category`
--
ALTER TABLE `tbl_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_food`
--
ALTER TABLE `tbl_food`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_order`
--
ALTER TABLE `tbl_order`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_category`
--
ALTER TABLE `tbl_category`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_food`
--
ALTER TABLE `tbl_food`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `tbl_order`
--
ALTER TABLE `tbl_order`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
