-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: May 21, 2026 at 05:40 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `prop_content_generator`
--

-- --------------------------------------------------------

--
-- Table structure for table `generated_content`
--

CREATE TABLE `generated_content` (
  `id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `content_type` varchar(50) NOT NULL,
  `generated_content` text NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `generated_content`
--

INSERT INTO `generated_content` (`id`, `property_id`, `content_type`, `generated_content`, `created_at`) VALUES
(4, 4, 'facebook', '🏡✨ Discover Your Dream Home at Green Valley Apartment! ✨🏡\n\nLooking for the perfect cozy nest in Adelaide? This beautiful 3-bedroom, 1-bath semi-detached home is ideal for small families ready to start their new chapter! 🌿\n\n✅ Spacious 1700 sq ft of comfort  \n✅ Convenient car parking 🚗  \n✅ Access to top-notch gym facilities 💪  \n\nAll this for just $12,000! Don’t miss out on this amazing opportunity to live in style and comfort.  \n\n📞 Ready to make the move? Contact us today and step into your future!  \n\n#GreenValleyApartment #AdelaideHomes #FamilyLiving #DreamHome #RealEstateDeals #HomeSweetHome', '2026-05-14 17:22:24'),
(6, 4, 'email', 'Subject: Discover Your Ideal Home at Green Valley Apartment – Semi-Detached Living in Adelaide\n\nDear [Recipient\'s Name],\n\nWe are excited to present to you the Green Valley Apartment, a charming semi-detached home perfectly suited for small families seeking comfort and convenience in Adelaide.\n\nKey Features of Green Valley Apartment:\n- Spacious 3 Bedrooms: Ample room for family living, guest visits, or a home office.\n- Well-Appointed Bathroom: Stylish and functional design for your daily ease.\n- Generous Living Area: 1,700 sq ft providing plenty of space to relax and entertain.\n- Dedicated Car Parking: Secure and convenient parking included.\n- Access to Gym Facilities: Stay active and healthy without leaving your community.\n- Prime Location in Adelaide: Enjoy proximity to schools, shopping, and recreational areas.\n\nAll of this is available for the attractive price of $12,000.\n\nGreen Valley Apartment offers the perfect blend of space, amenities, and location to support your family’s lifestyle. Don’t miss the opportunity to make this wonderful property your new home.\n\nPlease feel free to reply to this email or call us at [Your Contact Number] to schedule a viewing or to learn more.\n\nBest regards,  \n[Your Name]  \n[Your Position]  \n[Your Company]  \n[Your Contact Information]', '2026-05-14 18:03:14'),
(7, 6, 'email', 'Subject: Discover Your New Home at Lake View Apartment – Spacious 3-Bedroom Duplex in Adelaide\n\nDear [Recipient\'s Name],\n\nWe are pleased to present an exceptional opportunity to own a beautiful duplex at Lake View Apartment, located at 3/block C, Adelaide, South Australia. This spacious 3-bedroom, 1-bathroom residence offers a peaceful environment ideal for small families seeking comfort and convenience.\n\nProperty Highlights:\n- Generous living space of 1,700 sq. ft., thoughtfully designed for modern living\n- Three well-sized bedrooms providing ample room for family and guests\n- One full bathroom with contemporary fixtures\n- Access to exclusive facilities including secure car parking, a swimming pool, and a fully equipped gym\n- Situated in a tranquil neighborhood, perfect for relaxation and quality family time\n\nBenefits:\nLiving at Lake View Apartment means enjoying a harmonious balance between serene surroundings and easy access to local amenities. The community’s premium facilities promote a healthy and active lifestyle, while the duplex layout ensures privacy and spaciousness.\n\nPrice:\nThis incredible property is available for $12,000, offering remarkable value in the Adelaide real estate market.\n\nWe invite you to explore the possibility of making Lake View Apartment your new home. To schedule a private viewing or to receive more information, please contact us at your earliest convenience.\n\nThank you for considering this opportunity. We look forward to assisting you in finding your perfect home.\n\nBest regards,  \n[Your Name]  \n[Your Position]  \n[Real Estate Agency Name]  \n[Contact Information]  \n[Website URL]', '2026-05-18 20:32:58'),
(8, 15, 'facebook', '🌿 Welcome to Rosewood Retreat 🌿\n\nDiscover charm and comfort in this 3-bedroom, 2-bath semi-detached home at 4/A Street Park, Adelaide.  \n✨ Exposed timber beams & steep gabled roof  \n✨ Warm hardwood floors & country-style kitchen  \n✨ Surrounded by tranquil English gardens  \n✨ Car parking included  \n\nYour peaceful escape from the city awaits.  \n\n📍 1700 sq ft | Only $17,000  \n\nReady to make Rosewood Retreat yours?  \n👉 Message us today!', '2026-05-20 20:26:11');

-- --------------------------------------------------------

--
-- Table structure for table `property`
--

CREATE TABLE `property` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(200) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `description` text NOT NULL,
  `facilities` varchar(500) DEFAULT NULL,
  `rooms` int(11) DEFAULT NULL,
  `bathrooms` int(11) DEFAULT NULL,
  `price` varchar(100) DEFAULT NULL,
  `area` varchar(255) DEFAULT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `property`
--

INSERT INTO `property` (`id`, `name`, `type`, `location`, `description`, `facilities`, `rooms`, `bathrooms`, `price`, `area`, `images`, `created_at`, `updated_at`) VALUES
(4, 'Green Valley Apartment', 'Semi detached', 'Adelaide', 'Perfect for small families', 'Car parking and Gym Facilities', 3, 1, '12000', '1700', NULL, '2026-05-14 16:39:47', '2026-05-14 16:39:47'),
(6, 'Lake View Apartment', 'Duplex', '3/block C, Adelaide, South Australia', 'Perfect for small families by offering peaceful environment', 'Car parking, Swimming Pool and Gym Facilities', 3, 1, '12000', '1700', NULL, '2026-05-18 17:44:38', '2026-05-18 17:44:38'),
(14, 'Azure Crest', 'Modern Suburban Villa', '3/block C, Adelaide, South Australia', 'A contemporary two-story detached home featuring an open-concept layout, floor-to-ceiling windows, and a sleek minimalist interior. It boasts 4 bedrooms, 3 bathrooms, a landscaped backyard, and a spacious private deck, perfect for family living and entertaining.', 'Landscaped Backyard, and Spacious Private Deck', 3, 3, '17000', '1500', NULL, '2026-05-20 19:26:54', '2026-05-20 19:26:54'),
(15, 'Rosewood Retreat', 'Semi detached', '4/A, Street Park, Adelaide, South Australia', 'A charming, one-and-a-half-story dwelling built with exposed timber beams, a steep gabled roof, and a stone facade. Inside, it boasts warm hardwood floors and a country-style kitchen. Surrounded by English gardens, it provides a quiet and idyllic escape from city life.', 'English style garden with car parking area', 3, 2, '17000', '1700', NULL, '2026-05-20 19:53:15', '2026-05-20 19:53:15');

-- --------------------------------------------------------

--
-- Table structure for table `property_images`
--

CREATE TABLE `property_images` (
  `image_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `image_name` varchar(255) NOT NULL,
  `uploaded_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `property_images`
--

INSERT INTO `property_images` (`image_id`, `property_id`, `image_name`, `uploaded_at`) VALUES
(1, 4, 'property_4_property_image_1.jpeg', '2026-05-14 16:39:47'),
(2, 4, 'property_4_property_image_3.png', '2026-05-14 16:39:47'),
(4, 6, 'property_6_property_image_2.jpg', '2026-05-18 17:44:38'),
(10, 14, 'property_14_3.jpeg', '2026-05-20 19:26:54'),
(11, 14, 'property_14_5.png', '2026-05-20 19:26:54'),
(12, 14, 'property_14_2.jpg', '2026-05-20 19:26:54'),
(13, 14, 'property_14_1.jpeg', '2026-05-20 19:26:54'),
(16, 15, 'property_15_common_room.jpg', '2026-05-20 19:53:15'),
(17, 15, 'property_15_kitchen.jpeg', '2026-05-20 19:53:15'),
(18, 15, 'property_15_5.png', '2026-05-20 19:53:15'),
(19, 15, 'property_15_images_1.jpeg', '2026-05-20 19:53:15');

-- --------------------------------------------------------

--
-- Table structure for table `video_content`
--

CREATE TABLE `video_content` (
  `content_id` int(11) NOT NULL,
  `property_id` int(11) DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `filepath` varchar(255) DEFAULT NULL,
  `created_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `video_content`
--

INSERT INTO `video_content` (`content_id`, `property_id`, `filename`, `filepath`, `created_time`) VALUES
(6, 15, 'property_15_42f6271a.mp4', 'generated_videos/property_15_42f6271a.mp4', '2026-05-20 19:58:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `generated_content`
--
ALTER TABLE `generated_content`
  ADD PRIMARY KEY (`id`),
  ADD KEY `property_id` (`property_id`);

--
-- Indexes for table `property`
--
ALTER TABLE `property`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `property_images`
--
ALTER TABLE `property_images`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `property_id` (`property_id`);

--
-- Indexes for table `video_content`
--
ALTER TABLE `video_content`
  ADD PRIMARY KEY (`content_id`),
  ADD KEY `property_id` (`property_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `generated_content`
--
ALTER TABLE `generated_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `property`
--
ALTER TABLE `property`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `property_images`
--
ALTER TABLE `property_images`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `video_content`
--
ALTER TABLE `video_content`
  MODIFY `content_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `generated_content`
--
ALTER TABLE `generated_content`
  ADD CONSTRAINT `generated_content_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `property` (`id`);

--
-- Constraints for table `property_images`
--
ALTER TABLE `property_images`
  ADD CONSTRAINT `property_images_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `property` (`id`);

--
-- Constraints for table `video_content`
--
ALTER TABLE `video_content`
  ADD CONSTRAINT `video_content_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `property` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
