-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 26, 2026 at 05:36 PM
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
-- Database: `isa`
--

-- --------------------------------------------------------

--
-- Table structure for table `artist`
--

CREATE TABLE `artist` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artist`
--

INSERT INTO `artist` (`id`, `name`) VALUES
(1, 'Pink Floyd'),
(2, 'Slowdive'),
(3, 'Title Fight'),
(4, 'Pink Floyd'),
(5, 'Michael Jackson'),
(6, 'Nirvana'),
(7, 'Radiohead'),
(8, 'The Cure'),
(9, 'Deftones'),
(10, 'The Smiths'),
(11, 'Alice in Chains'),
(12, 'Pearl Jam'),
(13, 'Soundgarden'),
(14, 'My Bloody Valentine'),
(15, 'Cocteau Twins'),
(16, 'The Smashing Pumpkins'),
(17, 'Joy Division'),
(18, 'New Order'),
(19, 'The Beatles'),
(20, 'Led Zeppelin'),
(21, 'Black Sabbath'),
(22, 'Metallica'),
(23, 'System of a Down'),
(24, 'Linkin Park'),
(25, 'Green Day'),
(26, 'The Strokes'),
(27, 'Arctic Monkeys'),
(28, 'Queens of the Stone Age'),
(29, 'Foo Fighters'),
(30, 'The Doors'),
(31, 'David Bowie'),
(32, 'Fleetwood Mac'),
(33, 'The Velvet Underground'),
(34, 'The Clash'),
(35, 'Pixies'),
(36, 'Sonic Youth'),
(37, 'Mazzy Star'),
(38, 'Beach House'),
(39, 'Tame Impala');

-- --------------------------------------------------------

--
-- Table structure for table `genre`
--

CREATE TABLE `genre` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `genre`
--

INSERT INTO `genre` (`id`, `name`) VALUES
(1, 'Rock'),
(2, 'Shoegaze'),
(3, 'Alternative Rock'),
(6, 'Progressive Rock'),
(7, 'Psychedelic Rock'),
(8, 'Pop'),
(9, 'R&B'),
(10, 'Grunge'),
(11, 'Art Rock'),
(12, 'Gothic Rock'),
(13, 'Alternative Metal'),
(14, 'Post-Hardcore'),
(15, 'Emo');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('USER','ADMIN') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `first_name`, `last_name`, `email`, `password`, `role`) VALUES
(1, 'Martin', 'Milic', 'martin@mail.com', '$2a$10$4FSzcCpUkYbFdA0OpQap8OxFRoW9RtDmMDYXQVyQrAX.W.4jvo0Yy', 'ADMIN'),
(2, 'Neki', 'Korisnik', 'nekimail@mail.com', '$2a$12$AvIn.PnPf6ecqYdvhNUEfeSf0LkEYdlGmPTKeQEqNC9cPgntGUfEq', 'USER');

-- --------------------------------------------------------

--
-- Table structure for table `vinyl`
--

CREATE TABLE `vinyl` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `release_year` int(11) DEFAULT NULL,
  `artist_id` int(11) NOT NULL,
  `available` tinyint(1) NOT NULL,
  `rented_until` date DEFAULT NULL,
  `artist_name` varchar(255) DEFAULT NULL,
  `genre_names` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`genre_names`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vinyl`
--

INSERT INTO `vinyl` (`id`, `title`, `release_year`, `artist_id`, `available`, `rented_until`, `artist_name`, `genre_names`) VALUES
(17, 'White Pony', 2000, 9, 1, NULL, NULL, NULL),
(18, 'Souvlaki', 1993, 2, 1, NULL, NULL, NULL),
(19, 'Floral Green', 2012, 3, 1, NULL, NULL, NULL),
(21, 'The Dark Side of the Moon', 1973, 1, 1, NULL, NULL, NULL),
(22, 'Wish You Were Here', 1975, 1, 0, '2026-08-27', NULL, NULL),
(23, 'Thriller', 1982, 5, 1, NULL, NULL, NULL),
(24, 'Bad', 1987, 5, 1, NULL, NULL, NULL),
(25, 'Nevermind', 1991, 6, 0, '2026-08-30', NULL, NULL),
(26, 'title', 1, 1, 1, NULL, NULL, NULL),
(27, 'ALBUM', 1, 1, 1, NULL, NULL, NULL),
(28, 'asdffdsfds', 2022, 7, 1, NULL, NULL, NULL),
(29, 'dfg', 2202, 1, 1, NULL, NULL, NULL),
(31, 'Updated Album', 2020, 1, 0, '2026-08-30', NULL, NULL),
(32, 'Postman Test Album', 2020, 1, 1, NULL, NULL, NULL),
(33, 'The Wall', 1979, 1, 1, NULL, NULL, NULL),
(34, 'Animals', 1977, 1, 1, NULL, NULL, NULL),
(35, 'Meddle', 1971, 1, 1, NULL, NULL, NULL),
(36, 'The Piper at the Gates of Dawn', 1967, 1, 1, NULL, NULL, NULL),
(37, 'Just for a Day', 1991, 2, 1, NULL, NULL, NULL),
(38, 'Pygmalion', 1995, 2, 1, NULL, NULL, NULL),
(39, 'Slowdive', 2017, 2, 1, NULL, NULL, NULL),
(40, 'Everything Is Alive', 2023, 2, 1, NULL, NULL, NULL),
(41, 'Shed', 2011, 3, 1, NULL, NULL, NULL),
(42, 'Hyperview', 2015, 3, 1, NULL, NULL, NULL),
(43, 'Off the Wall', 1979, 5, 1, NULL, NULL, NULL),
(44, 'Dangerous', 1991, 5, 1, NULL, NULL, NULL),
(45, 'HIStory', 1995, 5, 1, NULL, NULL, NULL),
(46, 'Bleach', 1989, 6, 1, NULL, NULL, NULL),
(47, 'In Utero', 1993, 6, 1, NULL, NULL, NULL),
(48, 'MTV Unplugged in New York', 1994, 6, 1, NULL, NULL, NULL),
(49, 'Pablo Honey', 1993, 7, 1, NULL, NULL, NULL),
(50, 'The Bends', 1995, 7, 1, NULL, NULL, NULL),
(51, 'OK Computer', 1997, 7, 1, NULL, NULL, NULL),
(52, 'Kid A', 2000, 7, 1, NULL, NULL, NULL),
(53, 'In Rainbows', 2007, 7, 1, NULL, NULL, NULL),
(54, 'Seventeen Seconds', 1980, 8, 1, NULL, NULL, NULL),
(55, 'Pornography', 1982, 8, 1, NULL, NULL, NULL),
(56, 'Disintegration', 1989, 8, 1, NULL, NULL, NULL),
(57, 'Wish', 1992, 8, 1, NULL, NULL, NULL),
(58, 'Around the Fur', 1997, 9, 1, NULL, NULL, NULL),
(59, 'Deftones', 2003, 9, 1, NULL, NULL, NULL),
(60, 'Diamond Eyes', 2010, 9, 1, NULL, NULL, NULL),
(61, 'Koi No Yokan', 2012, 9, 1, NULL, NULL, NULL),
(62, 'The Smiths', 1984, 10, 1, NULL, NULL, NULL),
(63, 'Meat Is Murder', 1985, 10, 1, NULL, NULL, NULL),
(64, 'The Queen Is Dead', 1986, 10, 1, NULL, NULL, NULL),
(65, 'Facelift', 1990, 11, 1, NULL, NULL, NULL),
(66, 'Dirt', 1992, 11, 1, NULL, NULL, NULL),
(67, 'Alice in Chains', 1995, 11, 1, NULL, NULL, NULL),
(68, 'Ten', 1991, 12, 1, NULL, NULL, NULL),
(69, 'Vs.', 1993, 12, 1, NULL, NULL, NULL),
(70, 'Vitalogy', 1994, 12, 1, NULL, NULL, NULL),
(71, 'Badmotorfinger', 1991, 13, 1, NULL, NULL, NULL),
(72, 'Superunknown', 1994, 13, 1, NULL, NULL, NULL),
(73, 'Isnt Anything', 1988, 14, 1, NULL, NULL, NULL),
(74, 'Loveless', 1991, 14, 1, NULL, NULL, NULL),
(75, 'm b v', 2013, 14, 1, NULL, NULL, NULL),
(76, 'Treasure', 1984, 15, 1, NULL, NULL, NULL),
(77, 'Heaven or Las Vegas', 1990, 15, 1, NULL, NULL, NULL),
(78, 'Gish', 1991, 16, 1, NULL, NULL, NULL),
(79, 'Siamese Dream', 1993, 16, 1, NULL, NULL, NULL),
(80, 'Mellon Collie and the Infinite Sadness', 1995, 16, 1, NULL, NULL, NULL),
(81, 'Unknown Pleasures', 1979, 17, 1, NULL, NULL, NULL),
(82, 'Closer', 1980, 17, 1, NULL, NULL, NULL),
(83, 'Movement', 1981, 18, 1, NULL, NULL, NULL),
(84, 'Power Corruption and Lies', 1983, 18, 1, NULL, NULL, NULL),
(85, 'Rubber Soul', 1965, 19, 1, NULL, NULL, NULL),
(86, 'Revolver', 1966, 19, 1, NULL, NULL, NULL),
(87, 'Sgt. Peppers Lonely Hearts Club Band', 1967, 19, 1, NULL, NULL, NULL),
(88, 'Abbey Road', 1969, 19, 1, NULL, NULL, NULL),
(89, 'Led Zeppelin', 1969, 20, 1, NULL, NULL, NULL),
(90, 'Led Zeppelin II', 1969, 20, 1, NULL, NULL, NULL),
(91, 'Led Zeppelin IV', 1971, 20, 1, NULL, NULL, NULL),
(92, 'Black Sabbath', 1970, 21, 1, NULL, NULL, NULL),
(93, 'Paranoid', 1970, 21, 1, NULL, NULL, NULL),
(94, 'Master of Reality', 1971, 21, 1, NULL, NULL, NULL),
(95, 'Ride the Lightning', 1984, 22, 1, NULL, NULL, NULL),
(96, 'Master of Puppets', 1986, 22, 1, NULL, NULL, NULL),
(97, 'Metallica', 1991, 22, 1, NULL, NULL, NULL),
(98, 'System of a Down', 1998, 23, 1, NULL, NULL, NULL),
(99, 'Toxicity', 2001, 23, 1, NULL, NULL, NULL),
(100, 'Mezmerize', 2005, 23, 1, NULL, NULL, NULL),
(101, 'Hybrid Theory', 2000, 24, 1, NULL, NULL, NULL),
(102, 'Meteora', 2003, 24, 1, NULL, NULL, NULL),
(103, 'Dookie', 1994, 25, 1, NULL, NULL, NULL),
(104, 'American Idiot', 2004, 25, 1, NULL, NULL, NULL),
(105, 'Is This It', 2001, 26, 1, NULL, NULL, NULL),
(106, 'Room on Fire', 2003, 26, 1, NULL, NULL, NULL),
(107, 'Whatever People Say I Am, Thats What Im Not', 2006, 27, 1, NULL, NULL, NULL),
(108, 'Favourite Worst Nightmare', 2007, 27, 1, NULL, NULL, NULL),
(109, 'AM', 2013, 27, 1, NULL, NULL, NULL),
(110, 'Songs for the Deaf', 2002, 28, 1, NULL, NULL, NULL),
(111, 'Like Clockwork', 2013, 28, 1, NULL, NULL, NULL),
(112, 'The Doors', 1967, 30, 1, NULL, NULL, NULL),
(113, 'L.A. Woman', 1971, 30, 1, NULL, NULL, NULL),
(114, 'Hunky Dory', 1971, 31, 1, NULL, NULL, NULL),
(115, 'The Rise and Fall of Ziggy Stardust and the Spiders from Mars', 1972, 31, 1, NULL, NULL, NULL),
(116, 'Surfer Rosa', 1988, 35, 1, NULL, NULL, NULL),
(117, 'Doolittle', 1989, 35, 1, NULL, NULL, NULL),
(118, 'So Tonight That I Might See', 1993, 37, 1, NULL, NULL, NULL),
(119, 'Bloom', 2012, 38, 1, NULL, NULL, NULL),
(120, 'Currents', 2015, 39, 1, NULL, NULL, NULL),
(121, 'Postman Test Album', 2020, 1, 1, NULL, NULL, NULL),
(122, 'Postman Test Album', 2020, 1, 1, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `vinyl_genres`
--

CREATE TABLE `vinyl_genres` (
  `id` int(11) NOT NULL,
  `vinyl_id` int(11) NOT NULL,
  `genre_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vinyl_genres`
--

INSERT INTO `vinyl_genres` (`id`, `vinyl_id`, `genre_id`) VALUES
(21, 17, 13),
(22, 17, 3),
(23, 18, 2),
(24, 18, 3),
(26, 19, 14),
(27, 19, 15),
(32, 21, 6),
(33, 21, 7),
(35, 22, 1),
(36, 22, 6),
(38, 23, 8),
(39, 23, 9),
(41, 24, 8),
(42, 24, 9),
(44, 25, 3),
(45, 25, 10),
(47, 26, 1),
(48, 27, 1),
(49, 28, 3),
(50, 29, 3),
(52, 31, 1),
(53, 32, 1),
(54, 26, 6),
(55, 27, 6),
(56, 29, 6),
(57, 31, 6),
(58, 32, 6),
(59, 33, 6),
(60, 34, 6),
(61, 35, 6),
(62, 36, 6),
(69, 37, 2),
(70, 38, 2),
(71, 39, 2),
(72, 40, 2),
(73, 73, 2),
(74, 74, 2),
(75, 75, 2),
(76, 76, 2),
(77, 77, 2),
(84, 49, 3),
(85, 50, 3),
(86, 51, 3),
(87, 52, 3),
(88, 53, 3),
(89, 62, 3),
(90, 63, 3),
(91, 64, 3),
(92, 78, 3),
(93, 79, 3),
(94, 80, 3),
(95, 105, 3),
(96, 106, 3),
(97, 107, 3),
(98, 108, 3),
(99, 109, 3),
(100, 110, 3),
(101, 111, 3),
(102, 116, 3),
(103, 117, 3),
(115, 46, 10),
(116, 47, 10),
(117, 48, 10),
(118, 65, 10),
(119, 66, 10),
(120, 67, 10),
(121, 68, 10),
(122, 69, 10),
(123, 70, 10),
(124, 71, 10),
(125, 72, 10),
(130, 43, 8),
(131, 44, 8),
(132, 45, 8),
(133, 54, 12),
(134, 55, 12),
(135, 56, 12),
(136, 57, 12),
(137, 81, 12),
(138, 82, 12),
(140, 58, 13),
(141, 59, 13),
(142, 60, 13),
(143, 61, 13),
(144, 92, 13),
(145, 93, 13),
(146, 94, 13),
(147, 95, 13),
(148, 96, 13),
(149, 97, 13),
(150, 98, 13),
(151, 99, 13),
(152, 100, 13),
(153, 101, 13),
(154, 102, 13),
(155, 85, 1),
(156, 86, 1),
(157, 87, 1),
(158, 88, 1),
(159, 89, 1),
(160, 90, 1),
(161, 91, 1),
(162, 103, 1),
(163, 104, 1),
(164, 112, 1),
(165, 113, 1),
(166, 114, 1),
(167, 115, 1),
(170, 41, 14),
(171, 42, 14),
(173, 118, 7),
(174, 119, 7),
(175, 120, 7),
(176, 121, 1),
(177, 122, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `artist`
--
ALTER TABLE `artist`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `genre`
--
ALTER TABLE `genre`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_email_uq` (`email`);

--
-- Indexes for table `vinyl`
--
ALTER TABLE `vinyl`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vinyl_artist_artist_id_fk` (`artist_id`);

--
-- Indexes for table `vinyl_genres`
--
ALTER TABLE `vinyl_genres`
  ADD PRIMARY KEY (`id`),
  ADD KEY `genre_vinyl_genre_genre_id_fk` (`genre_id`),
  ADD KEY `vinyl_vinyl_genre_vinyl_id_fk` (`vinyl_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `artist`
--
ALTER TABLE `artist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `genre`
--
ALTER TABLE `genre`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `vinyl`
--
ALTER TABLE `vinyl`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `vinyl_genres`
--
ALTER TABLE `vinyl_genres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `vinyl`
--
ALTER TABLE `vinyl`
  ADD CONSTRAINT `vinyl_artist_artist_id_fk` FOREIGN KEY (`artist_id`) REFERENCES `artist` (`id`);

--
-- Constraints for table `vinyl_genres`
--
ALTER TABLE `vinyl_genres`
  ADD CONSTRAINT `genre_vinyl_genre_genre_id_fk` FOREIGN KEY (`genre_id`) REFERENCES `genre` (`id`),
  ADD CONSTRAINT `vinyl_vinyl_genre_vinyl_id_fk` FOREIGN KEY (`vinyl_id`) REFERENCES `vinyl` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
