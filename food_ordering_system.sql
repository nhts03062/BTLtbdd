SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- Database: `food_ordering_system`


CREATE TABLE `Addresses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(50) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(100) NOT NULL,
  `postal_code` varchar(10) DEFAULT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Addresses`
--

INSERT INTO `Addresses` (`id`, `user_id`, `name`, `label`, `address`, `city`, `postal_code`, `phone_number`, `note`, `created_at`, `updated_at`) VALUES
(1, 1, 'Vu Minh Thuan', 'Work', '182 Pham The Hien P.6 Q.8', 'TP.HCM', NULL, '0899449596', '', '2024-11-22 16:13:08', '2024-11-22 16:13:08'),
(2, 1, 'Lionel Messi', 'Work', '14 Nguyen Van Bao', 'TP.HCM', NULL, '0903673337', 'giao toi cong nha H', '2024-11-22 16:32:17', '2024-11-22 16:32:17'),
(3, 1, 'Vu Minh Thuan', 'Work', '1752 Pham The Hien P.6 Q.8', 'TP.HCM', NULL, '0899449596', '', '2024-11-23 13:01:02', '2024-11-23 13:01:02'),
(4, 1, 'MAi', 'Work', '182 Dang Thuc Lieng P.4 Q.8', 'TP.HCM', NULL, '0899449596', 'alo alo', '2024-11-23 13:05:45', '2024-11-23 13:05:45'),
(5, 1, 'Vu THuan', 'Home', '182 Dang Thuc Lieng P.4 Q.8', 'TP.HCM', NULL, '0967387676', 'alo alo', '2024-11-23 13:14:23', '2024-11-23 13:14:23'),
(6, 1, 'Vu Minh Thuan', 'Work', '14 Nguyen Van Bao', 'TP.HCM', NULL, '0903673337', 'Alo alo', '2024-11-23 16:38:23', '2024-11-23 16:38:23'),
(7, 1, 'Vu Minh Thuan', 'Home', '14 Nguyen Van Bao P.4 Q.8', 'Nghe An', NULL, '0899449596', 'Alo alo', '2024-11-23 17:44:37', '2024-11-23 17:44:37'),
(8, 6, 'Nguyen Van A', 'Home', '123 Nguyen Van Linh', 'TP.HCM', NULL, '0912345678', 'Giao hàng nhanh', '2024-11-23 17:46:00', '2024-11-23 17:46:00'),
(9, 6, 'Vu Minh Thuan', 'Work', '182 Pham The Hien P.1 Q.8', 'TP.HCM', NULL, '0967387676', 'Alo alo', '2024-11-23 17:58:16', '2024-11-23 17:58:16'),
(10, 6, 'Xuan Mai', 'Work', '182 Dang Thuc Lieng P.4 Q.8', 'TP.HCM', NULL, '0903673337', 'Alo giao toi nha cong den', '2024-11-23 21:02:24', '2024-11-23 21:02:24'),
(11, 6, 'Vu Minh Thuan', 'Home', '14 Nguyen Van Bao P.4 Q.8', 'TP.HCM', NULL, '0899449596', 'Alo alo', '2024-11-23 21:52:50', '2024-11-23 21:52:50'),
(12, 6, 'Vu Minh Thuan', 'Work', '14 Nguyen Van Luong', 'TP.HCM', NULL, '0899449596', 'Alo alo', '2024-11-23 21:59:52', '2024-11-23 21:59:52'),
(13, 7, 'Vu Minh Tuan', 'Home', '14 Pham The Hien P.6 Q.8', 'TP.HCM', NULL, '0903673337', 'alo alo', '2024-11-23 22:58:21', '2024-11-23 22:58:21'),
(14, 8, 'Le Ton Tan', 'Work', '14 Nguyen Van Bao P.4 Q.Go Vap', 'TP.HCM', NULL, '0967387676', 'Alo toi keu a7', '2024-11-24 12:35:17', '2024-11-24 12:35:17'),
(15, 9, 'Phi VU', 'Work', '14 Nguyen Van Bao P.4 Q.Go Vap', 'TP.HCM', NULL, '0903673337', 'Alo alo', '2024-11-24 13:08:49', '2024-11-24 13:08:49'),
(16, 10, 'Nguyen Huu Tuan', 'Home', '182 Dang Thuc Lieng P.4 Q.8', 'TP.HCM', NULL, '0903673337', 'Giao toi tan phong nha anh', '2024-11-24 13:50:18', '2024-11-24 13:50:18'),
(17, 6, 'Vu Thuan', 'Home', '14 Nguyen Van Bao P.4 Go Vap', 'TP.HCM', NULL, '0899449596', 'Giao toi tan nha', '2024-11-24 14:57:11', '2024-11-24 14:57:11');

-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `image_path` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `image_path`) VALUES
(1, 'Tasty Dishes', 'https://www.fundayholidays.com/wp-content/uploads/2021/01/10-TASTY-STREET-FOODS-IN-INDIA.jpg'),
(2, 'Delicious Meals', 'https://media.istockphoto.com/id/1316145932/photo/table-top-view-of-spicy-food.jpg?s=612x612&w=0&k=20&c=eaKRSIAoRGHMibSfahMyQS6iFADyVy1pnPdy1O5rZ98='),
(3, 'Fresh Drinks', 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/29/73/b3/7f/new-all-you-can-eat-menu.jpg?w=600&h=400&s=1');

-- --------------------------------------------------------

--
-- Table structure for table `CartItems`
--

CREATE TABLE `CartItems` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `menu_item_id` int(11) NOT NULL,
  `size` varchar(10) DEFAULT NULL,
  `toppings` varchar(255) DEFAULT NULL,
  `spiciness` varchar(20) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `special_note` text DEFAULT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `CartItems`
--

INSERT INTO `CartItems` (`id`, `user_id`, `menu_item_id`, `size`, `toppings`, `spiciness`, `quantity`, `special_note`, `total_price`, `name`, `image`) VALUES
(1, 1, 37, 'S', 'Cheese Cheddar', 'Very hot', 1, 'Anh yeu em', 35.00, '', ''),
(2, 1, 29, 'M', 'Corn,Cheese Cheddar,Salted egg', 'No', 2, '', 74.00, '', ''),
(3, 1, 29, 'M', 'Corn,Cheese Cheddar,Salted egg', 'No', 2, '', 74.00, '', ''),
(4, 1, 29, 'L', '', 'No', 80, '', 2000.00, '', ''),
(5, 1, 29, 'L', '', 'No', 1, '', 25.00, '', ''),
(6, 1, 36, 'L', '', 'No', 5, '', 140.00, '', ''),
(7, 1, 36, 'L', '', 'No', 1, '', 28.00, '', ''),
(9, 1, 29, 'L', '', 'No', 2, 'aloalo', 50.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(10, 1, 30, 'L', '', 'No', 1, 'Anh yeu em', 35.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(11, 1, 30, 'M', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'Anh yeu em', 47.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(12, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 1, 'Alo alo', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(13, 1, 30, 'L', '', 'No', 7, '', 245.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(14, 1, 31, 'L', '', 'No', 2, '', 90.00, 'Burger Bliss', 'https://www.foodandwine.com/thmb/DI29Houjc_ccAtFKly0BbVsusHc=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/crispy-comte-cheesburgers-FT-RECIPE0921-6166c6552b7148e8a8561f7765ddf20b.jpg'),
(15, 1, 29, 'L', '', 'No', 2, 'em', 50.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(16, 1, 1, 'L', '', 'No', 3, '', 91.50, 'Sauté Chicken Rice', 'https://www.washingtonpost.com/resizer/khkSibPc7BT4lVxbYCS1zkDLSfM=/arc-anglerfish-washpost-prod-washpost/public/3TEFTVR7HAI63DDOSODL27GYEY.jpg'),
(17, 1, 15, 'L', '', 'No', 1, '', 29.00, 'Combo B', 'https://www.southernliving.com/thmb/UfsmR5OQyqgZSf3qiNs0ZiL2Jts=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/mamas-fried-chicken_audit1819_beauty_197-9d9a60dbcede4c7984c6d670fba69e08.jpg'),
(18, 1, 29, 'M', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 1, 'alo  ', 37.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(19, 1, 29, 'M', 'Salted egg,Cheese Cheddar,Corn', 'No', 1, '', 37.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(20, 1, 31, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'alo alo', 62.00, 'Burger Bliss', 'https://www.foodandwine.com/thmb/DI29Houjc_ccAtFKly0BbVsusHc=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/crispy-comte-cheesburgers-FT-RECIPE0921-6166c6552b7148e8a8561f7765ddf20b.jpg'),
(21, 1, 30, 'L', 'Corn,Salted egg,Cheese Cheddar', 'Very hot', 1, 'Alo alo', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(22, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 12, '', 504.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(23, 1, 30, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Hot', 1, 'Alo alo', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(24, 1, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'Hot', 1, 'Ai daayyy', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(25, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 4, '', 168.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(26, 1, 30, 'L', 'Cheese Cheddar,Corn,Salted egg', 'Hot', 1, 'Alo alo', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(27, 1, 29, 'L', 'Cheese Cheddar,Corn,Salted egg', 'Hot', 2, '', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(28, 1, 29, 'L', 'Cheese Cheddar', 'Very hot', 1, '', 30.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(29, 1, 29, 'M', '', 'No', 3, '', 60.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(30, 1, 29, 'L', '', 'No', 1, 'aaaaaa', 25.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(31, 1, 29, 'L', 'Cheese Cheddar,Corn,Salted egg', 'No', 5, '', 210.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(32, 1, 29, 'L', 'Salted egg,Cheese Cheddar', 'Very hot', 1, '', 40.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(33, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Hot', 5, '', 210.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(34, 1, 29, 'L', '', 'No', 2, 'anh  yeu em', 50.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(35, 1, 29, 'L', '', 'No', 1, 'ai day', 25.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(36, 1, 30, 'L', 'Cheese Cheddar,Corn,Salted egg', 'Very hot', 1, '', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(37, 1, 29, 'L', 'Cheese Cheddar,Corn,Salted egg', 'No', 1, 'aaaaaa', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(38, 1, 29, 'L', 'Cheese Cheddar,Corn,Salted egg', 'No', 1, 'aaaaaaa', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(39, 1, 30, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'aloaalalalaala', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(40, 1, 29, 'L', '', 'No', 1, 'Em day and oiw', 25.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(41, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, '1234', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(42, 1, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'No', 2, '3456', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(43, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, '111111aaaaa', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(44, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 2, '222353435345', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(45, 1, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'No', 2, '', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(46, 1, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'No', 2, 'Emoiw and aaha', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(47, 1, 29, 'L', '', 'No', 2, '123aloalo', 50.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(48, 1, 29, 'L', '', 'Hot', 1, '@', 25.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(49, 1, 32, 'L', '', 'No', 3, '@@', 165.00, 'Pasta Palace', 'https://cdn.apartmenttherapy.info/image/upload/f_jpg,q_auto:eco,c_fill,g_auto,w_1500,ar_1:1/k%2FPhoto%2FRecipes%2F2023-01-Caramelized-Tomato-Paste-Pasta%2F06-CARAMELIZED-TOMATO-PASTE-PASTA-039'),
(50, 1, 30, 'L', 'Salted egg,Cheese Cheddar,Corn', 'Hot', 1, '', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(51, 1, 29, 'M', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 2, '@@@@', 74.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(52, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 2, '@#', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(53, 1, 1, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, '', 47.50, 'Sauté Chicken Rice', 'https://www.washingtonpost.com/resizer/khkSibPc7BT4lVxbYCS1zkDLSfM=/arc-anglerfish-washpost-prod-washpost/public/3TEFTVR7HAI63DDOSODL27GYEY.jpg'),
(54, 1, 6, 'M', 'Cheese Cheddar,Salted egg,Corn', 'No', 1, '', 33.00, 'Mango Madness Smoothie', 'https://www.recipetineats.com/tachyon/2023/09/Crispy-fried-chicken-burgers_5.jpg'),
(55, 1, 7, 'L', '', 'No', 1, '', 19.50, 'Choco Banana Shake', 'https://www.eatingwell.com/thmb/4kSA74_Mla_NI9U4qYzGLBxpk18=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/45362581-cf369c6f2e2443099def79688d15f955.jpg'),
(56, 1, 30, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, '', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(57, 1, 29, 'L', 'Salted egg,Corn,Cheese Cheddar', 'No', 3, '', 126.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(58, 1, 30, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'abc', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(59, 1, 29, 'L', 'Cheese Cheddar,Salted egg,Corn', 'No', 2, '', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(60, 1, 29, 'L', 'Cheese Cheddar,Salted egg,Corn', 'No', 1, 'em day', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(61, 1, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'Hot', 1, 'alcosass', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(62, 1, 29, 'L', 'Cheese Cheddar,Corn,Salted egg', 'Very hot', 1, '', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(63, 1, 29, 'L', 'Corn,Salted egg,Cheese Cheddar', 'Hot', 1, '', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(64, 1, 29, 'L', 'Cheese Cheddar,Salted egg,Corn', 'Very hot', 1, '', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(65, 1, 29, 'L', 'Salted egg', 'No', 1, '', 35.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(66, 1, 1, 'L', '', 'Very hot', 1, 'ok em nehs', 30.50, 'Sauté Chicken Rice', 'https://www.washingtonpost.com/resizer/khkSibPc7BT4lVxbYCS1zkDLSfM=/arc-anglerfish-washpost-prod-washpost/public/3TEFTVR7HAI63DDOSODL27GYEY.jpg'),
(67, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 1, 'Ski 123', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(68, 1, 30, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 2, 'alo 123', 104.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(69, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 2, 'Khong hanh tay', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(70, 1, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'No', 2, 'Ok chuws', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(71, 1, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'Very hot', 2, '123456', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(72, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'Lan cuoi', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(73, 1, 29, 'L', 'Corn,Salted egg,Cheese Cheddar', 'No', 1, 'Ok chot', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(74, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'alo alo', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(75, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 1, 'Cuuuuuu ga ', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(76, 1, 29, 'L', '', 'Very hot', 1, '', 25.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(77, 1, 30, 'L', '', 'No', 1, 'alo em zai', 35.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(78, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'id 5', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(79, 1, 29, 'L', 'Salted egg,Corn,Cheese Cheddar', 'No', 2, 'messi', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(80, 1, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'anh laf id so 6', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(81, 6, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 2, 'Cam on vi da co gang', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(82, 6, 29, 'L', '', 'No', 4, '', 100.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(83, 6, 29, 'L', 'Cheese Cheddar,Salted egg,Corn', 'No', 1, 'Id: 6', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(84, 6, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'No', 1, 'Chot don nha', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(85, 6, 29, 'L', 'Cheese Cheddar,Salted egg,Corn', 'Very hot', 1, '', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(86, 6, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 1, 'alo alo id ai day', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(87, 6, 29, 'L', 'Cheese Cheddar,Corn,Salted egg', 'Very hot', 1, 'Alo aloaaoaoa', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(88, 7, 29, 'L', '', 'No', 1, '', 25.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(89, 7, 1, 'L', '', 'No', 1, '', 30.50, 'Sauté Chicken Rice', 'https://www.washingtonpost.com/resizer/khkSibPc7BT4lVxbYCS1zkDLSfM=/arc-anglerfish-washpost-prod-washpost/public/3TEFTVR7HAI63DDOSODL27GYEY.jpg'),
(90, 6, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 1, '', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(91, 6, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 1, 'alo', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(92, 6, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, 'Ai aiaiaiaa', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(93, 6, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'No', 1, '', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(94, 7, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 1, '', 42.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(95, 7, 30, 'L', 'Salted egg,Cheese Cheddar,Corn', 'Very hot', 1, 'id la 7', 52.00, 'Sushi World', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg'),
(96, 7, 32, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 1, 'a7 la ai', 72.00, 'Pasta Palace', 'https://cdn.apartmenttherapy.info/image/upload/f_jpg,q_auto:eco,c_fill,g_auto,w_1500,ar_1:1/k%2FPhoto%2FRecipes%2F2023-01-Caramelized-Tomato-Paste-Pasta%2F06-CARAMELIZED-TOMATO-PASTE-PASTA-039'),
(97, 6, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 2, 'Chot done', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(98, 6, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'No', 2, '', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(99, 8, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 2, 'Anh 7 mai dinh', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(100, 9, 29, 'L', 'Salted egg,Cheese Cheddar,Corn', 'Very hot', 2, 'Phi vu fan anh 7', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(101, 10, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 2, 'alo alo', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg'),
(102, 6, 29, 'L', 'Corn,Cheese Cheddar,Salted egg', 'Very hot', 2, 'Giao tan cua', 84.00, 'Pizza Delight', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `background_color` varchar(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `icon`, `background_color`) VALUES
(1, 'Ricee', 'restaurant-outline', '#B3E5FC'),
(2, 'Healthy', 'leaf-outline', '#C8E6C9'),
(3, 'Drink', 'wine-outline', '#FFCCBC'),
(4, 'Fastfood', 'fast-food-outline', '#FFE0B2');

-- --------------------------------------------------------

--
-- Table structure for table `Combos`
--

CREATE TABLE `Combos` (
  `id` int(11) NOT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `reviews` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Combos`
--

INSERT INTO `Combos` (`id`, `restaurant_id`, `name`, `description`, `price`, `rating`, `reviews`, `image`) VALUES
(1, 1, 'Combo A', 'Fried Chicken, Chicken Rice & Salad', 25.00, 4.5, 90, 'https://static.toiimg.com/thumb/61589069.cms?imgsize=788682&width=800&height=800'),
(2, 1, 'Combo B', 'Fried Chicken (Small) & Potatoes', 19.00, 4.6, 75, 'https://www.southernliving.com/thmb/UfsmR5OQyqgZSf3qiNs0ZiL2Jts=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/mamas-fried-chicken_audit1819_beauty_197-9d9a60dbcede4c7984c6d670fba69e08.jpg'),
(3, 1, 'Combo C', 'Fried Chicken, Chicken Rice & Salad', 25.00, 4.5, 90, 'https://www.andy-cooks.com/cdn/shop/articles/20230826032636-andy-20cooks-20-20korean-20fried-20chicken_1181x.jpg?v=1693088250'),
(4, 1, 'Combo D', 'Fried Chicken (Small) & Potatoes', 19.00, 4.6, 75, 'https://img.tastelife.tv/assets/uploads/2020/06/Rose_Fried_Chicken_Chef_John_00897_thumb-1200x675.jpg'),
(5, 2, 'Smoothie & Salad Combo', 'Mango Madness Smoothie với Fresh Garden Salad', 20.00, 4.8, 120, 'https://i0.wp.com/www.peanutbutterrunner.com/wp-content/uploads/2021/09/9.2salad3.jpg?fit=1000%2C1000&ssl=1'),
(6, 2, 'Berry Blast Combo', 'Mixed Berry Parfait kết hợp với Strawberry Delight Smoothie', 18.00, 4.7, 110, 'https://www.eatingwell.com/thmb/rmLlvSjdnJCCy_7iqqj3x7XS72c=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/chopped-power-salad-with-chicken-0ad93f1931524a679c0f8854d74e6e57.jpg'),
(7, 2, 'Choco Banana Combo', 'Choco Banana Shake và Chocolate Chip Cookie', 15.00, 4.6, 130, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUdPECz4hTn5T1atx5YhnXK-2_y48pWjnvuw&s'),
(8, 3, 'Chicken Caesar & Club Combo', 'Chicken Caesar Sandwich và Italian Club Sandwich', 22.50, 4.7, 140, 'https://s23209.pcdn.co/wp-content/uploads/2023/01/220905_DD_Chx-Caesar-Salad_051.jpg'),
(9, 3, 'Sandwich & Smoothie Combo', 'Italian Club Sandwich với một ly smoothie trái cây', 19.00, 4.6, 125, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvmo9xbv8d8RgiMd6GrokF0RX8eAQKzEgdHw&s'),
(10, 3, 'Breakfast Delight Combo', 'Mixed Berry Parfait cùng với croissant', 16.00, 4.8, 115, 'https://images.immediate.co.uk/production/volatile/sites/30/2017/08/smoothie-bowl-3a8632c.jpg?quality=90&resize=556,505'),
(11, 4, 'Double Cheeseburger & Fries Combo', 'Double Cheeseburger cùng với khoai tây chiên', 20.00, 4.8, 210, 'https://www.allrecipes.com/thmb/UsNtGp9OgIsKw6cPqGQ-CxLmnTE=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/AR-72657-best-hamburger-ever-ddmfs-4x3-hero-878e801ab30445988d007461782b3c25.jpg'),
(12, 4, 'Chicken Tenders & Fries Combo', 'Gà rán giòn và khoai tây chiên', 18.50, 4.7, 200, 'https://img.freepik.com/premium-photo/fried-chicken-with-french-fries-nuggets-meal_1339-41027.jpg'),
(13, 4, 'Burger Bliss Combo', 'Burger Bliss với một ly soda', 25.00, 4.9, 180, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5MOrrdlgdQ5XJXaYAhksCuLx6seN50UEUhg&s');

-- --------------------------------------------------------

--
-- Table structure for table `FoodItems`
--

CREATE TABLE `FoodItems` (
  `food_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `rating` decimal(3,1) DEFAULT NULL,
  `reviews` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `item_type` enum('recommended','menu','combo') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `FoodSizes`
--

CREATE TABLE `FoodSizes` (
  `id` int(11) NOT NULL,
  `menu_item_id` int(11) DEFAULT NULL,
  `label` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `FoodSpicinessOptions`
--

CREATE TABLE `FoodSpicinessOptions` (
  `id` int(11) NOT NULL,
  `label` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `FoodToppings`
--

CREATE TABLE `FoodToppings` (
  `id` int(11) NOT NULL,
  `label` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `MenuItems`
--

CREATE TABLE `MenuItems` (
  `id` int(11) NOT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `reviews` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `item_type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `MenuItems`
--

INSERT INTO `MenuItems` (`id`, `restaurant_id`, `name`, `description`, `price`, `rating`, `reviews`, `image`, `item_type`) VALUES
(1, 1, 'Sauté Chicken Rice', 'Sauté chicken, Rice', 20.50, 4.5, 99, 'https://www.washingtonpost.com/resizer/khkSibPc7BT4lVxbYCS1zkDLSfM=/arc-anglerfish-washpost-prod-washpost/public/3TEFTVR7HAI63DDOSODL27GYEY.jpg', 'Menu'),
(2, 1, 'Chicken Burger', 'Fried chicken, Cheese & Burger', 15.00, 4.5, 99, 'https://www.recipetineats.com/tachyon/2023/09/Crispy-fried-chicken-burgers_5.jpg', 'Menu'),
(3, 1, 'Fried Chicken', 'Sauté chicken, Rice', 15.00, 4.5, 99, 'https://www.washingtonpost.com/resizer/khkSibPc7BT4lVxbYCS1zkDLSfM=/arc-anglerfish-washpost-prod-washpost/public/3TEFTVR7HAI63DDOSODL27GYEY.jpg', 'Menu'),
(4, 1, 'Chicken Salad', 'Sauté chicken, Rice', 15.00, 4.5, 99, 'https://www.recipetineats.com/tachyon/2023/09/Crispy-fried-chicken-burgers_5.jpg', 'Menu'),
(5, 2, 'Strawberry Delight Smoothie', 'Fresh strawberries, yogurt, honey', 10.00, 4.7, 150, 'https://www.eatingwell.com/thmb/4kSA74_Mla_NI9U4qYzGLBxpk18=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/45362581-cf369c6f2e2443099def79688d15f955.jpg', 'Menu'),
(6, 2, 'Mango Madness Smoothie', 'Ripe mangoes, banana, coconut milk', 11.00, 4.8, 135, 'https://www.recipetineats.com/tachyon/2023/09/Crispy-fried-chicken-burgers_5.jpg', 'Menu'),
(7, 2, 'Choco Banana Shake', 'Banana, chocolate syrup, almond milk', 9.50, 4.6, 120, 'https://www.eatingwell.com/thmb/4kSA74_Mla_NI9U4qYzGLBxpk18=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/45362581-cf369c6f2e2443099def79688d15f955.jpg', 'Menu'),
(8, 3, 'Chicken Caesar Sandwich', 'Grilled chicken, Caesar dressing, lettuce', 12.00, 4.6, 140, 'https://images.unsplash.com/photo-1551782450-a2132b4ba21d', 'Menu'),
(9, 3, 'Italian Club Sandwich', 'Turkey, bacon, lettuce, tomato, mayo', 13.50, 4.5, 110, 'https://www.southernliving.com/thmb/UW4kKKL-_M3WgP7pkL6Pb6lwcgM=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Ham_Sandwich_011-1-49227336bc074513aaf8fdbde440eafe.jpg', 'Menu'),
(10, 3, 'Mixed Berry Parfait', 'Greek yogurt, mixed berries, granola', 8.00, 4.7, 125, 'https://buona.com/wp-content/uploads/2021/09/burger_double_cheese.jpg', 'Menu'),
(11, 4, 'Double Cheeseburger', 'Two beef patties, cheddar cheese, pickles', 16.00, 4.8, 200, 'https://buona.com/wp-content/uploads/2021/09/burger_double_cheese.jpg', 'Menu'),
(12, 4, 'Crispy Chicken Tenders', 'Crispy fried chicken, served with dipping sauce', 14.00, 4.7, 180, 'https://www.allrecipes.com/thmb/smc8F-SohMO5r1TaufxlkrULXjo=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/273852-EasyBakedChikenTenders-3X2-0354-1c36a6289fac49ac8dba9c598602116a.jpg', 'Menu'),
(13, 4, 'Classic French Fries', 'Golden fries, lightly salted', 6.00, 4.5, 170, 'https://www.allrecipes.com/thmb/smc8F-SohMO5r1TaufxlkrULXjo=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/273852-EasyBakedChikenTenders-3X2-0354-1c36a6289fac49ac8dba9c598602116a.jpg', 'Menu'),
(14, 1, 'Combo A', 'Fried Chicken, Chicken Rice & Salad', 25.00, 4.5, 90, 'https://static.toiimg.com/thumb/61589069.cms?imgsize=788682&width=800&height=800', 'Combo'),
(15, 1, 'Combo B', 'Fried Chicken (Small) & Potatoes', 19.00, 4.6, 75, 'https://www.southernliving.com/thmb/UfsmR5OQyqgZSf3qiNs0ZiL2Jts=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/mamas-fried-chicken_audit1819_beauty_197-9d9a60dbcede4c7984c6d670fba69e08.jpg', 'Combo'),
(16, 1, 'Combo C', 'Fried Chicken, Chicken Rice & Salad', 25.00, 4.5, 90, 'https://www.andy-cooks.com/cdn/shop/articles/20230826032636-andy-20cooks-20-20korean-20fried-20chicken_1181x.jpg?v=1693088250', 'Combo'),
(17, 1, 'Combo D', 'Fried Chicken (Small) & Potatoes', 19.00, 4.6, 75, 'https://img.tastelife.tv/assets/uploads/2020/06/Rose_Fried_Chicken_Chef_John_00897_thumb-1200x675.jpg', 'Combo'),
(18, 2, 'Smoothie & Salad Combo', 'Mango Madness Smoothie với Fresh Garden Salad', 20.00, 4.8, 120, 'https://i0.wp.com/www.peanutbutterrunner.com/wp-content/uploads/2021/09/9.2salad3.jpg?fit=1000%2C1000&ssl=1', 'Combo'),
(19, 2, 'Berry Blast Combo', 'Mixed Berry Parfait kết hợp với Strawberry Delight Smoothie', 18.00, 4.7, 110, 'https://www.eatingwell.com/thmb/rmLlvSjdnJCCy_7iqqj3x7XS72c=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/chopped-power-salad-with-chicken-0ad93f1931524a679c0f8854d74e6e57.jpg', 'Combo'),
(20, 2, 'Choco Banana Combo', 'Choco Banana Shake và Chocolate Chip Cookie', 15.00, 4.6, 130, 'https://i0.wp.com/www.peanutbutterrunner.com/wp-content/uploads/2021/09/9.2salad3.jpg?fit=1000%2C1000&ssl=1', 'Combo'),
(21, 3, 'Chicken Caesar & Club Combo', 'Chicken Caesar Sandwich và Italian Club Sandwich', 22.50, 4.7, 140, 'https://s23209.pcdn.co/wp-content/uploads/2023/01/220905_DD_Chx-Caesar-Salad_051.jpg', 'Combo'),
(22, 3, 'Sandwich & Smoothie Combo', 'Italian Club Sandwich với một ly smoothie trái cây', 19.00, 4.6, 125, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvmo9xbv8d8RgiMd6GrokF0RX8eAQKzEgdHw&s', 'Combo'),
(23, 3, 'Breakfast Delight Combo', 'Mixed Berry Parfait cùng với croissant', 16.00, 4.8, 115, 'https://images.immediate.co.uk/production/volatile/sites/30/2017/08/smoothie-bowl-3a8632c.jpg?quality=90&resize=556,505', 'Combo'),
(24, 4, 'Double Cheeseburger & Fries Combo', 'Double Cheeseburger cùng với khoai tây chiên', 20.00, 4.8, 210, 'https://www.allrecipes.com/thmb/UsNtGp9OgIsKw6cPqGQ-CxLmnTE=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/AR-72657-best-hamburger-ever-ddmfs-4x3-hero-878e801ab30445988d007461782b3c25.jpg', 'Combo'),
(25, 4, 'Chicken Tenders & Fries Combo', 'Gà rán giòn và khoai tây chiên', 18.50, 4.7, 200, 'https://img.freepik.com/premium-photo/fried-chicken-with-french-fries-nuggets-meal_1339-41027.jpg', 'Combo'),
(26, 4, 'Burger Bliss Combo', 'Burger Bliss với một ly soda', 25.00, 4.9, 180, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5MOrrdlgdQ5XJXaYAhksCuLx6seN50UEUhg&s', 'Combo'),
(29, 1, 'Pizza Delight', 'Cheesiest pizza in the city', 15.00, 4.8, 100, 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg', 'Recommend'),
(30, 1, 'Sushi World', 'Authentic Japanese sushi', 25.00, 4.6, 1100, 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg', 'Recommend'),
(31, 1, 'Burger Bliss', 'Juicy burgers made to perfection', 35.00, 4.5, 365, 'https://www.foodandwine.com/thmb/DI29Houjc_ccAtFKly0BbVsusHc=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/crispy-comte-cheesburgers-FT-RECIPE0921-6166c6552b7148e8a8561f7765ddf20b.jpg', 'Recommend'),
(32, 1, 'Pasta Palace', 'Delicious Italian pasta dishes', 45.00, 4.7, 222, 'https://cdn.apartmenttherapy.info/image/upload/f_jpg,q_auto:eco,c_fill,g_auto,w_1500,ar_1:1/k%2FPhoto%2FRecipes%2F2023-01-Caramelized-Tomato-Paste-Pasta%2F06-CARAMELIZED-TOMATO-PASTE-PASTA-039', 'Recommend'),
(36, 2, 'Pepperoni Pizza', 'Spicy pepperoni and mozzarella cheese', 18.00, 4.9, 150, 'https://s23209.pcdn.co/wp-content/uploads/2023/01/220905_DD_Chx-Caesar-Salad_051.jpg', 'Recommend'),
(37, 2, 'Dragon Roll Sushi', 'Delicious sushi roll with avocado and eel', 30.00, 4.7, 1200, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvmo9xbv8d8RgiMd6GrokF0RX8eAQKzEgdHw&s', 'Recommend'),
(38, 2, 'Beef Supreme Burger', 'Grilled beef patty with melted cheese and vegetables', 38.00, 4.6, 400, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvmo9xbv8d8RgiMd6GrokF0RX8eAQKzEgdHw&s', 'Recommend'),
(39, 2, 'Fettuccine Alfredo', 'Classic fettuccine pasta with creamy Alfredo sauce', 50.00, 4.8, 300, 'https://images.immediate.co.uk/production/volatile/sites/30/2017/08/smoothie-bowl-3a8632c.jpg?quality=90&resize=556,505', 'Recommend'),
(40, 3, 'Margherita Pizza', 'Tomato, mozzarella, and fresh basil', 16.00, 4.8, 200, 'https://www.allrecipes.com/thmb/UsNtGp9OgIsKw6cPqGQ-CxLmnTE=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/AR-72657-best-hamburger-ever-ddmfs-4x3-hero-878e801ab30445988d007461782b3c25.jpg', 'Recommend'),
(41, 3, 'Tempura Sushi', 'Crispy shrimp tempura sushi roll', 28.00, 4.6, 1000, 'https://img.freepik.com/premium-photo/fried-chicken-with-french-fries-nuggets-meal_1339-41027.jpg', 'Recommend'),
(42, 3, 'BBQ Chicken Burger', 'Juicy chicken patty with BBQ sauce and pickles', 32.00, 4.5, 350, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvmo9xbv8d8RgiMd6GrokF0RX8eAQKzEgdHw&s', 'Recommend'),
(43, 3, 'Spaghetti Bolognese', 'Classic spaghetti with beef Bolognese sauce', 48.00, 4.7, 280, 'https://images.immediate.co.uk/production/volatile/sites/30/2017/08/smoothie-bowl-3a8632c.jpg?quality=90&resize=556,505', 'Recommend'),
(44, 4, 'Hawaiian Pizza', 'Ham, pineapple, and mozzarella cheese', 20.00, 4.7, 175, 'https://static.toiimg.com/thumb/61589069.cms?imgsize=788682&width=800&height=800', 'Recommend'),
(45, 4, 'California Roll', 'Crab, avocado, cucumber, and tobiko', 22.00, 4.6, 950, 'https://img.freepik.com/premium-photo/fried-chicken-with-french-fries-nuggets-meal_1339-41027.jpg', 'Recommend'),
(46, 4, 'Cheeseburger Deluxe', 'Double beef patty with cheese, lettuce, and tomato', 40.00, 4.5, 420, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvmo9xbv8d8RgiMd6GrokF0RX8eAQKzEgdHw&s', 'Recommend'),
(47, 4, 'Lasagna', 'Layered pasta with beef and cheese', 52.00, 4.8, 350, 'https://img.tastelife.tv/assets/uploads/2020/06/Rose_Fried_Chicken_Chef_John_00897_thumb-1200x675.jpg', 'Recommend');

-- --------------------------------------------------------

--
-- Table structure for table `OrderItems`
--

CREATE TABLE `OrderItems` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `cart_item_id` int(11) NOT NULL,
  `size` varchar(10) DEFAULT NULL,
  `toppings` varchar(250) DEFAULT NULL,
  `spiciness` varchar(20) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `special_note` text DEFAULT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Orders`
--

CREATE TABLE `Orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `address_id` int(11) NOT NULL,
  `delivery_address` text NOT NULL,
  `delivery_name` varchar(255) NOT NULL,
  `delivery_phone` varchar(15) NOT NULL,
  `delivery_time` datetime DEFAULT NULL,
  `payment_method_id` int(11) NOT NULL,
  `voucher_id` int(11) DEFAULT NULL,
  `promotion` decimal(10,2) DEFAULT 0.00,
  `delivery_fee` decimal(10,2) DEFAULT 0.00,
  `total_price` decimal(10,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Orders`
--

INSERT INTO `Orders` (`id`, `user_id`, `address_id`, `delivery_address`, `delivery_name`, `delivery_phone`, `delivery_time`, `payment_method_id`, `voucher_id`, `promotion`, `delivery_fee`, `total_price`, `created_at`, `updated_at`) VALUES
(1, 7, 13, '14 Pham The Hien P.6 Q.8', 'Vu Minh Tuan', '0903673337', '2024-11-23 15:58:40', 1, NULL, 0.00, 2.00, 27.00, '2024-11-23 22:58:41', '2024-11-23 22:58:41'),
(2, 7, 13, '14 Pham The Hien P.6 Q.8', 'Vu Minh Tuan', '0903673337', '2024-11-23 15:59:24', 1, 3, 2.50, 2.00, 24.50, '2024-11-23 22:59:25', '2024-11-23 22:59:25'),
(3, 7, 13, '14 Pham The Hien P.6 Q.8', 'Vu Minh Tuan', '0903673337', '2024-11-23 16:04:00', 1, 3, 5.00, 2.00, 47.00, '2024-11-23 23:04:01', '2024-11-23 23:04:01'),
(4, 7, 13, '14 Pham The Hien P.6 Q.8', 'Vu Minh Tuan', '0903673337', '2024-11-23 16:12:59', 1, 3, 5.00, 2.00, 47.00, '2024-11-23 23:13:00', '2024-11-23 23:13:00'),
(5, 7, 13, '14 Pham The Hien P.6 Q.8', 'Vu Minh Tuan', '0903673337', '2024-11-23 16:36:20', 1, NULL, 12.08, 2.00, 70.43, '2024-11-23 23:36:20', '2024-11-23 23:36:20'),
(6, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 16:37:25', 1, NULL, 12.08, 2.00, 70.43, '2024-11-23 23:37:26', '2024-11-23 23:37:26'),
(7, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 16:37:42', 1, NULL, 12.08, 2.00, 70.43, '2024-11-23 23:37:43', '2024-11-23 23:37:43'),
(8, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 16:40:28', 1, NULL, 12.08, 2.00, 70.43, '2024-11-23 23:40:29', '2024-11-23 23:40:29'),
(9, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 16:42:28', 1, NULL, 12.08, 2.00, 70.43, '2024-11-23 23:42:29', '2024-11-23 23:42:29'),
(10, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 17:24:02', 1, NULL, 12.08, 2.00, 70.43, '2024-11-24 00:24:03', '2024-11-24 00:24:03'),
(11, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 17:24:58', 1, NULL, 12.08, 2.00, 70.43, '2024-11-24 00:24:59', '2024-11-24 00:24:59'),
(12, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 17:29:29', 1, NULL, 16.65, 2.00, 96.35, '2024-11-24 00:29:30', '2024-11-24 00:29:30'),
(13, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 17:32:57', 1, NULL, 21.22, 2.00, 122.28, '2024-11-24 00:32:58', '2024-11-24 00:32:58'),
(14, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 17:43:21', 1, NULL, 12.60, 2.00, 73.40, '2024-11-24 00:43:22', '2024-11-24 00:43:22'),
(15, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 17:43:53', 1, 5, 2.00, 2.00, 126.00, '2024-11-24 00:43:54', '2024-11-24 00:43:54'),
(16, 6, 11, '14 Nguyen Van Bao P.4 Q.8', 'Vu Minh Thuan', '0899449596', '2024-11-23 17:47:40', 1, 5, 2.00, 2.00, 126.00, '2024-11-24 00:47:41', '2024-11-24 00:47:41'),
(17, 6, 11, '14 Nguyen Van Bao P.4 Q.8', 'Vu Minh Thuan', '0899449596', '2024-11-23 17:51:00', 1, 5, 2.00, 2.00, 126.00, '2024-11-24 00:51:00', '2024-11-24 00:51:00'),
(18, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 18:07:21', 1, NULL, 0.00, 2.00, 44.00, '2024-11-24 01:07:21', '2024-11-24 01:07:21'),
(19, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-23 18:07:31', 1, NULL, 0.00, 2.00, 44.00, '2024-11-24 01:07:32', '2024-11-24 01:07:32'),
(20, 6, 8, '123 Nguyen Van Linh', 'Nguyen Van A', '0912345678', '2024-11-23 18:07:41', 1, NULL, 0.00, 2.00, 44.00, '2024-11-24 01:07:42', '2024-11-24 01:07:42'),
(21, 6, 8, '123 Nguyen Van Linh', 'Nguyen Van A', '0912345678', '2024-11-23 18:08:04', 1, NULL, 0.00, 2.00, 44.00, '2024-11-24 01:08:05', '2024-11-24 01:08:05'),
(22, 6, 8, '123 Nguyen Van Linh', 'Nguyen Van A', '0912345678', '2024-11-23 18:12:17', 1, NULL, 0.00, 2.00, 44.00, '2024-11-24 01:12:18', '2024-11-24 01:12:18'),
(23, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-24 03:05:34', 1, 5, 2.00, 2.00, 84.00, '2024-11-24 10:05:39', '2024-11-24 10:05:39'),
(24, 6, 9, '182 Pham The Hien P.1 Q.8', 'Vu Minh Thuan', '0967387676', '2024-11-24 03:07:40', 1, 5, 2.00, 2.00, 84.00, '2024-11-24 10:07:45', '2024-11-24 10:07:45'),
(25, 6, 12, '14 Nguyen Van Luong', 'Vu Minh Thuan', '0899449596', '2024-11-24 03:18:29', 1, 5, 2.00, 2.00, 84.00, '2024-11-24 10:18:33', '2024-11-24 10:18:33'),
(26, 6, 12, '14 Nguyen Van Luong', 'Vu Minh Thuan', '0899449596', '2024-11-24 03:21:30', 1, 5, 2.00, 2.00, 84.00, '2024-11-24 10:21:35', '2024-11-24 10:21:35'),
(27, 6, 12, '14 Nguyen Van Luong', 'Vu Minh Thuan', '0899449596', '2024-11-24 03:24:08', 1, 5, 2.00, 2.00, 84.00, '2024-11-24 10:24:13', '2024-11-24 10:24:13'),
(28, 6, 8, '123 Nguyen Van Linh', 'Nguyen Van A', '0912345678', '2024-11-24 03:25:03', 1, NULL, 0.00, 2.00, 44.00, '2024-11-24 10:25:08', '2024-11-24 10:25:08'),
(29, 6, 8, '123 Nguyen Van Linh', 'Nguyen Van A', '0912345678', '2024-11-24 03:31:32', 4, 5, 2.00, 2.00, 42.00, '2024-11-24 10:31:36', '2024-11-24 10:31:36'),
(30, 6, 8, '123 Nguyen Van Linh', 'Nguyen Van A', '0912345678', '2024-11-24 03:32:10', 4, 5, 2.00, 2.00, 42.00, '2024-11-24 10:32:15', '2024-11-24 10:32:15'),
(31, 6, 8, '123 Nguyen Van Linh', 'Nguyen Van A', '0912345678', '2024-11-24 03:38:11', 4, 5, 2.00, 2.00, 42.00, '2024-11-24 10:38:16', '2024-11-24 10:38:16'),
(32, 8, 14, '14 Nguyen Van Bao P.4 Q.Go Vap', 'Le Ton Tan', '0967387676', '2024-11-24 05:35:56', 4, 6, 12.60, 2.00, 73.40, '2024-11-24 12:35:56', '2024-11-24 12:35:56'),
(33, 8, 14, '14 Nguyen Van Bao P.4 Q.Go Vap', 'Le Ton Tan', '0967387676', '2024-11-24 05:36:31', 4, 6, 12.60, 2.00, 73.40, '2024-11-24 12:36:32', '2024-11-24 12:36:32'),
(34, 9, 15, '14 Nguyen Van Bao P.4 Q.Go Vap', 'Phi VU', '0903673337', '2024-11-24 06:09:38', 4, 6, 12.60, 2.00, 73.40, '2024-11-24 13:09:38', '2024-11-24 13:09:38'),
(35, 10, 16, '182 Dang Thuc Lieng P.4 Q.8', 'Nguyen Huu Tuan', '0903673337', '2024-11-24 06:50:37', 4, 5, 2.00, 2.00, 84.00, '2024-11-24 13:50:38', '2024-11-24 13:50:38'),
(36, 6, 17, '14 Nguyen Van Bao P.4 Go Vap', 'Vu Thuan', '0899449596', '2024-11-24 07:57:52', 4, 5, 2.00, 2.00, 168.00, '2024-11-24 14:57:53', '2024-11-24 14:57:53');

-- --------------------------------------------------------

--
-- Table structure for table `Orderss`
--

CREATE TABLE `Orderss` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `delivery_address_id` int(11) DEFAULT NULL,
  `delivery_time` varchar(255) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `delivery_fee` decimal(10,2) DEFAULT NULL,
  `promotion` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `OrderVouchers`
--

CREATE TABLE `OrderVouchers` (
  `order_voucher_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `voucher_id` int(11) DEFAULT NULL,
  `applied_value` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `PaymentMethods`
--

CREATE TABLE `PaymentMethods` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `PaymentMethods`
--

INSERT INTO `PaymentMethods` (`id`, `name`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Ví ShopeePay', 'wallet', '2024-11-22 22:29:02', NULL),
(2, 'Tiền mặt', 'cash-outline', '2024-11-22 22:29:02', NULL),
(3, 'Thẻ Tín dụng/ Ghi nợ', 'card-outline', '2024-11-22 22:29:02', NULL),
(4, 'ATM/ Internet Banking', 'card', '2024-11-22 22:29:02', '2024-11-22 22:32:05');

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

CREATE TABLE `promotions` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `price` varchar(50) NOT NULL,
  `button_text` varchar(50) NOT NULL,
  `image_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `promotions`
--

INSERT INTO `promotions` (`id`, `title`, `price`, `button_text`, `image_url`) VALUES
(1, 'Join Party', '$1', 'SEE MORE', 'https://nhahangso.com/wp-content/uploads/2022/11/Fast-food.webp');

-- --------------------------------------------------------

--
-- Table structure for table `recommended_for_you`
--

CREATE TABLE `recommended_for_you` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `time` varchar(50) NOT NULL,
  `rating` decimal(2,1) NOT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT 0,
  `review` int(11) DEFAULT 0,
  `restaurant_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recommended_for_you`
--

INSERT INTO `recommended_for_you` (`id`, `name`, `description`, `time`, `rating`, `tags`, `image_path`, `price`, `review`, `restaurant_id`) VALUES
(1, 'Pizza Delight', 'Cheesiest pizza in the city', '30 mins', 4.8, 'Discount,Popular', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg', 15, 100, 1),
(2, 'Sushi World', 'Authentic Japanese sushi', '25 mins', 4.6, 'Freeship,Fresh', 'https://sushiworld.com.vn/wp-content/uploads/2023/11/c.jpg', 25, 1100, 1),
(3, 'Burger Bliss', 'Juicy burgers made to perfection', '20 mins', 4.5, 'Deal of the Day', 'https://www.foodandwine.com/thmb/DI29Houjc_ccAtFKly0BbVsusHc=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/crispy-comte-cheesburgers-FT-RECIPE0921-6166c6552b7148e8a8561f7765ddf20b.jpg', 35, 365, 1),
(4, 'Pasta Palace', 'Delicious Italian pasta dishes', '40 mins', 4.7, 'Free Dessert,Special Offer', 'https://cdn.apartmenttherapy.info/image/upload/f_jpg,q_auto:eco,c_fill,g_auto,w_1500,ar_1:1/k%2FPhoto%2FRecipes%2F2023-01-Caramelized-Tomato-Paste-Pasta%2F06-CARAMELIZED-TOMATO-PASTE-PASTA-039', 45, 222, 1);

-- --------------------------------------------------------

--
-- Table structure for table `recommended_items`
--

CREATE TABLE `recommended_items` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `details` varchar(255) NOT NULL,
  `tags` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recommended_items`
--

INSERT INTO `recommended_items` (`id`, `name`, `image_url`, `details`, `tags`) VALUES
(1, 'Bamsu Restaurant', 'https://snack-code-uploads.s3.us-west-1.amazonaws.com/~asset/6c9e181ef826dfd9c05c68b1e633e659', '20 mins • 4.1', 'Freeship'),
(2, 'BFresh Coffee', 'https://info.ehl.edu/hubfs/Coffee%20Culture_featured%202-1.jpg', '30 mins • 4.5', 'Freeship, Near you'),
(3, 'Loran Seatrain', 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/13/8c/22/0d/salle-principale.jpg?w=400&h=300&s=1', '30 mins • 4.0', 'Deal $1');

-- --------------------------------------------------------

--
-- Table structure for table `restaurants`
--

CREATE TABLE `restaurants` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `time` varchar(50) NOT NULL,
  `rating` decimal(2,1) NOT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `open_time` varchar(50) DEFAULT NULL,
  `close_time` varchar(50) DEFAULT NULL,
  `reviews` int(11) DEFAULT NULL,
  `min_price` decimal(10,2) DEFAULT NULL,
  `max_price` decimal(10,2) DEFAULT NULL,
  `distance` decimal(10,2) DEFAULT NULL,
  `voucher_count` int(11) DEFAULT 0,
  `review_count` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `restaurants`
--

INSERT INTO `restaurants` (`id`, `name`, `type`, `time`, `rating`, `tags`, `image_path`, `address`, `open_time`, `close_time`, `reviews`, `min_price`, `max_price`, `distance`, `voucher_count`, `review_count`) VALUES
(1, 'Hana Chicken', 'Fried Chicken', '15 mins', 4.8, 'Freeship, Near you', 'https://img.dominos.vn/cach-lam-pizza-thap-cam-2.jpg', '123 Main St', '6', '9', 289, 5.00, 50.00, 2.00, 2, 140),
(2, 'Bamsu Restaurant', 'Chicken Salad, Sandwich & Desserts', '35 mins', 4.1, 'Freeship', 'https://cdn.tgdd.vn/2020/07/CookProduct/11-1200x676-1.jpg', '456 Elm St', '8', '10', 300, 10.00, 70.00, 3.75, 4, 240),
(3, 'Neighbor Milk', 'Dairy Drinks & Smoothies', '35 mins', 4.1, 'Freeship', 'https://snack-code-uploads.s3.us-west-1.amazonaws.com/~asset/6c9e181ef826dfd9c05c68b1e633e659', '789 Oak Ave', '7', '11', 250, 8.00, 60.00, 2.50, 8, 420),
(4, 'Tasty Bites', 'Fast Food', '20 mins', 4.5, 'Partner', 'https://assets.epicurious.com/photos/59a862ef4dac1b653786f1cd/1:1/w_775%2Cc_limit/baked-penne-pasta-with-green-chiles-recipe-083117.jpg', '321 Pine Blvd', '9', '8', 150, 6.00, 40.00, 1.80, 11, 630);

-- --------------------------------------------------------

--
-- Table structure for table `Reviews`
--

CREATE TABLE `Reviews` (
  `id` int(11) NOT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `user_name` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `review_time` varchar(50) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `review_text` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Reviews`
--

INSERT INTO `Reviews` (`id`, `restaurant_id`, `user_name`, `avatar`, `review_time`, `rating`, `review_text`) VALUES
(1, 1, 'Jinny Oslin', 'https://avatarfiles.alphacoders.com/244/244597.jpg', 'A day ago', 4.5, 'Quick delivery, good dishes. I love the chicken burger.'),
(2, 1, 'John Doe', 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/65/20180610_FIFA_Friendly_Match_Austria_vs._Brazil_Neymar_850_1705.jpg/1200px-20180610_FIFA_Friendly_Match_Austria_vs._Brazil_Neymar_850_1705.jpg', '2 days ago', 4.0, 'Fresh ingredients and tasty flavors!'),
(3, 2, 'Anna Lee', 'https://plus.unsplash.com/premium_photo-1690579805273-fd0c7b08035d?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxjb2xsZWN0aW9uLXBhZ2V8MTF8eERvMjRpT2tKbVV8fGVufDB8fHx8fA%3D%3D', '3 days ago', 4.7, 'Delicious dairy drinks! The smoothies are super creamy and fresh. Highly recommend the mango smoothie!'),
(4, 2, 'Michael Brown', 'https://www.shutterstock.com/image-photo/adult-female-avatar-image-on-260nw-2420293027.jpg', '1 week ago', 4.8, 'Great variety of smoothies and drinks. Loved the strawberry shake, and the atmosphere was cozy.'),
(5, 3, 'Emily Clark', 'https://www.shutterstock.com/image-photo/adult-male-avatar-image-on-260nw-2419151003.jpg', '5 days ago', 4.6, 'Amazing sandwiches and desserts! The chicken salad sandwich was perfectly seasoned, and the desserts were heavenly. A great place for a quick bite.'),
(6, 3, 'John Smith', 'https://plus.unsplash.com/premium_photo-1690397038570-7ec0cacb37f2?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxjb2xsZWN0aW9uLXBhZ2V8NHxCeUF4WXY4Y2dpa3x8ZW58MHx8fHx8', '2 days ago', 4.5, 'Friendly staff and the food is always fresh. I love the variety in the menu, especially the sandwiches and smoothies.'),
(7, 4, 'Sarah Johnson', 'https://plus.unsplash.com/premium_photo-1689977927774-401b12d137d6?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8bWFuJTIwYXZhdGFyfGVufDB8fDB8fHww', '3 days ago', 4.9, 'Fast food with a gourmet touch! The burger was juicy and flavorful, and the fries were crispy. Great value for the price.'),
(8, 4, 'Chris Evans', 'https://plus.unsplash.com/premium_photo-1689539137236-b68e436248de?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8bWFuJTIwYXZhdGFyfGVufDB8fDB8fHww', '1 week ago', 4.7, 'Excellent fast food! The service was quick, and the food tasted amazing. Highly recommend the double cheeseburger!');

-- --------------------------------------------------------

--
-- Table structure for table `sale_items`
--

CREATE TABLE `sale_items` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `details` varchar(255) NOT NULL,
  `tags` varchar(255) NOT NULL,
  `discount` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale_items`
--

INSERT INTO `sale_items` (`id`, `name`, `image_url`, `details`, `tags`, `discount`) VALUES
(1, 'Laura Green', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRBj9UeXC5jDCPDBwYSBW9iip-Jfcjy8_JpCA&s', '30 mins • 4.2', 'Deal $1', '-50%'),
(2, 'Little Milk', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDlpVWRT5SGmXQIhMPOVL_WH5rP5AH9mtmgQ&s', '15 mins • 4.8', 'Freeship', '-35%'),
(3, 'Pasta Emporium', 'https://static.vinwonders.com/production/italian-restaurants-in-ho-chi-minh-city-banner.jpg', '30 mins • 4.1', 'Deal $1', '-25%');

-- --------------------------------------------------------

--
-- Table structure for table `Users`
--

CREATE TABLE `Users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `default_address_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Users`
--

INSERT INTO `Users` (`id`, `name`, `email`, `password`, `phone_number`, `created_at`, `updated_at`, `default_address_id`) VALUES
(1, 'John Doe', 'john.doe@example.com', 'hashed_password_1', '1234567890', '2024-11-20 14:21:42', NULL, NULL),
(2, 'Jane Smith', 'jane.smith@example.com', 'hashed_password_2', '0987654321', '2024-11-20 14:21:42', NULL, NULL),
(3, 'Alice Johnson', 'alice.johnson@example.com', 'hashed_password_3', '1122334455', '2024-11-20 14:21:42', NULL, NULL),
(4, 'Vu Thuan', 'minhthuan@gmail.com', '$2b$10$bktde4RfTsA5meOCoAwm2uT3OlzF8lTNudzouDy0F2Y.0lfEu2Ik.', '0899449596', '2024-11-23 10:30:03', NULL, NULL),
(5, 'Vu Minh Thuan', 'minhthuan20192020@gmail.com', '$2b$10$.q4ZTabkUZFSxhGoAomixulPIFDXNntQswMj6SsxFgRa6ypYO5zua', '0903673337', '2024-11-23 10:31:43', NULL, NULL),
(6, 'Vu Minh Mai', 'minhthuan1@gmail.com', '$2b$10$glOtCwXPNzIJ5oTcPUIZluC.VdPfF6ejLE3FNmitbYv2d5n2u07E.', '0899449596', '2024-11-23 11:36:22', NULL, NULL),
(7, 'Vu Minh Tuan', 'minhtuan1@gmail.com', '$2b$10$p0DV11Zz2b5aQjKAjhzEOOGiZzeAkYDMETDUj9d.6Rtpk9jy1mm2a', '0903673337', '2024-11-23 22:56:57', NULL, NULL),
(8, 'Le Ton Tan', 'letontan20192020@gmail.com', '$2b$10$9foCfUjfZBPJ7ktKi/8LTOghJFOoDnK0/0oA8furO3kGsZ2foquOu', '0967387676', '2024-11-24 12:28:39', NULL, NULL),
(9, 'Nguyen Phi Vu', 'phivu@gmail.com', '$2b$10$HvImJ2wBrndIul4dAifBLO.mpcSgke3sZzY5fFUdjrcURR/yA7/NK', '0903673337', '2024-11-24 13:04:40', NULL, NULL),
(10, 'Huu Tuan', 'huutuan123@gmail.com', '$2b$10$nnoJ0FSYp7sVLJHZkJ5uleaR3dh2gBOrekzHru7CnJ3qgLDgYU2Iq', '0903673337', '2024-11-24 13:47:38', NULL, NULL),
(12, 'Thuan', 'minhthuan3@gmail.com', '$2b$10$cbzfXhJ3uPzZs8LigUfmNOXIgKHfpJJq6BXe06SeMR1miVkA0RpXG', '0899449596', '2024-12-06 12:16:21', NULL, NULL),
(13, 'Xuan Mai', 'xuanmai@gmail.com', '$2b$10$On.5xml7vk65YusW6PQ7V.zWgMQE/gAo/EhJo9.ok8ax7MCA6ViwO', '0899449595', '2024-12-10 09:57:45', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users01`
--

CREATE TABLE `users01` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `default_address_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Vouchers`
--

CREATE TABLE `Vouchers` (
  `voucher_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `value` decimal(10,2) DEFAULT NULL,
  `conditions` varchar(255) DEFAULT NULL,
  `icon` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Vouchers`
--

INSERT INTO `Vouchers` (`voucher_id`, `name`, `value`, `conditions`, `icon`) VALUES
(1, '-10%', 10.00, NULL, 'pricetag'),
(2, '-$1 shipping fee', 1.00, NULL, 'bicycle'),
(3, '-10% for E-wallet', 10.00, NULL, 'wallet'),
(4, '-30% for bill over $50', 15.00, NULL, 'cash'),
(5, 'Freeship', 2.00, NULL, 'car'),
(6, '-15%', 15.00, NULL, 'pricetag'),
(8, '-20% for first order', 20.00, NULL, 'gift'),
(9, '-5% for using Visa card', 5.00, NULL, 'card-outline'),
(11, '-25% for bill over $100', 25.00, NULL, 'pricetag-outline'),
(15, '-50% for Selected Items', 50.00, NULL, 'pricetags-outline');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Addresses`
--
ALTER TABLE `Addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `CartItems`
--
ALTER TABLE `CartItems`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_item_id` (`menu_item_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Combos`
--
ALTER TABLE `Combos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- Indexes for table `FoodItems`
--
ALTER TABLE `FoodItems`
  ADD PRIMARY KEY (`food_id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- Indexes for table `FoodSizes`
--
ALTER TABLE `FoodSizes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_item_id` (`menu_item_id`);

--
-- Indexes for table `FoodSpicinessOptions`
--
ALTER TABLE `FoodSpicinessOptions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `FoodToppings`
--
ALTER TABLE `FoodToppings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `MenuItems`
--
ALTER TABLE `MenuItems`
  ADD PRIMARY KEY (`id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- Indexes for table `OrderItems`
--
ALTER TABLE `OrderItems`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `cart_item_id` (`cart_item_id`);

--
-- Indexes for table `Orders`
--
ALTER TABLE `Orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `address_id` (`address_id`),
  ADD KEY `payment_method_id` (`payment_method_id`),
  ADD KEY `voucher_id` (`voucher_id`);

--
-- Indexes for table `Orderss`
--
ALTER TABLE `Orderss`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `delivery_address_id` (`delivery_address_id`);

--
-- Indexes for table `OrderVouchers`
--
ALTER TABLE `OrderVouchers`
  ADD PRIMARY KEY (`order_voucher_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `voucher_id` (`voucher_id`);

--
-- Indexes for table `PaymentMethods`
--
ALTER TABLE `PaymentMethods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recommended_for_you`
--
ALTER TABLE `recommended_for_you`
  ADD PRIMARY KEY (`id`),
  ADD KEY `restaurant_id` (`restaurant_id`) USING BTREE;

--
-- Indexes for table `recommended_items`
--
ALTER TABLE `recommended_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `restaurants`
--
ALTER TABLE `restaurants`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Reviews`
--
ALTER TABLE `Reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- Indexes for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Users`
--
ALTER TABLE `Users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `users01`
--
ALTER TABLE `users01`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `Vouchers`
--
ALTER TABLE `Vouchers`
  ADD PRIMARY KEY (`voucher_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Addresses`
--
ALTER TABLE `Addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `CartItems`
--
ALTER TABLE `CartItems`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Combos`
--
ALTER TABLE `Combos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `FoodItems`
--
ALTER TABLE `FoodItems`
  MODIFY `food_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `FoodSizes`
--
ALTER TABLE `FoodSizes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `FoodSpicinessOptions`
--
ALTER TABLE `FoodSpicinessOptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `FoodToppings`
--
ALTER TABLE `FoodToppings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `MenuItems`
--
ALTER TABLE `MenuItems`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `OrderItems`
--
ALTER TABLE `OrderItems`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Orders`
--
ALTER TABLE `Orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `Orderss`
--
ALTER TABLE `Orderss`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `OrderVouchers`
--
ALTER TABLE `OrderVouchers`
  MODIFY `order_voucher_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `PaymentMethods`
--
ALTER TABLE `PaymentMethods`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `promotions`
--
ALTER TABLE `promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `recommended_for_you`
--
ALTER TABLE `recommended_for_you`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `recommended_items`
--
ALTER TABLE `recommended_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `restaurants`
--
ALTER TABLE `restaurants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Reviews`
--
ALTER TABLE `Reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `sale_items`
--
ALTER TABLE `sale_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `Users`
--
ALTER TABLE `Users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users01`
--
ALTER TABLE `users01`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Vouchers`
--
ALTER TABLE `Vouchers`
  MODIFY `voucher_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Addresses`
--
ALTER TABLE `Addresses`
  ADD CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `Users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `CartItems`
--
ALTER TABLE `CartItems`
  ADD CONSTRAINT `cartitems_ibfk_1` FOREIGN KEY (`menu_item_id`) REFERENCES `MenuItems` (`id`),
  ADD CONSTRAINT `cartitems_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `Users` (`id`);

--
-- Constraints for table `Combos`
--
ALTER TABLE `Combos`
  ADD CONSTRAINT `combos_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `Restaurants` (`id`);

--
-- Constraints for table `FoodItems`
--
ALTER TABLE `FoodItems`
  ADD CONSTRAINT `fooditems_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `FoodSizes`
--
ALTER TABLE `FoodSizes`
  ADD CONSTRAINT `foodsizes_ibfk_1` FOREIGN KEY (`menu_item_id`) REFERENCES `MenuItems` (`id`);

--
-- Constraints for table `MenuItems`
--
ALTER TABLE `MenuItems`
  ADD CONSTRAINT `menuitems_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `Restaurants` (`id`);

--
-- Constraints for table `OrderItems`
--
ALTER TABLE `OrderItems`
  ADD CONSTRAINT `orderitems_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `Orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orderitems_ibfk_2` FOREIGN KEY (`cart_item_id`) REFERENCES `CartItems` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `Orders`
--
ALTER TABLE `Orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `Users` (`id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`address_id`) REFERENCES `Addresses` (`id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`payment_method_id`) REFERENCES `PaymentMethods` (`id`),
  ADD CONSTRAINT `orders_ibfk_4` FOREIGN KEY (`voucher_id`) REFERENCES `Vouchers` (`voucher_id`);

--
-- Constraints for table `Orderss`
--
ALTER TABLE `Orderss`
  ADD CONSTRAINT `orderss_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `Users` (`id`),
  ADD CONSTRAINT `orderss_ibfk_2` FOREIGN KEY (`delivery_address_id`) REFERENCES `Addresses` (`id`);

--
-- Constraints for table `OrderVouchers`
--
ALTER TABLE `OrderVouchers`
  ADD CONSTRAINT `ordervouchers_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `Orders` (`order_id`),
  ADD CONSTRAINT `ordervouchers_ibfk_2` FOREIGN KEY (`voucher_id`) REFERENCES `Vouchers` (`voucher_id`);

--
-- Constraints for table `recommended_for_you`
--
ALTER TABLE `recommended_for_you`
  ADD CONSTRAINT `fk_restaurant_id` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `Reviews`
--
ALTER TABLE `Reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `Restaurants` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
