-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 09, 2026 at 08:32 AM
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
-- Database: `sports`
--

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `title` varchar(80) NOT NULL,
  `summary` varchar(254) NOT NULL,
  `content` text NOT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp(),
  `category_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `image_id` int(11) DEFAULT NULL,
  `published` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(24) NOT NULL,
  `description` varchar(254) NOT NULL,
  `navigation` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `description`, `navigation`) VALUES
(1, 'Extreme Sports', 'Activities like surfing and mountain biking', 1),
(2, 'Team Sports', 'Competitives games like basketball,soccer and volleyball', 1),
(3, 'Racket Sports', 'Precision and speed in tennis and badminton', 1),
(4, 'Combat Sports', 'Martial arts and Professional Boxing', 1);

-- --------------------------------------------------------

--
-- Table structure for table `image`
--

CREATE TABLE `image` (
  `id` int(11) NOT NULL,
  `file` varchar(254) NOT NULL,
  `alt` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `image`
--

INSERT INTO `image` (`id`, `file`, `alt`) VALUES
(1, 'marathon-finish.jpg', 'Close-up of a runner crossing the finish line'),
(2, 'slam-dunk.jpg', 'Action shot of a basketball player dunking'),
(3, 'olympic-pool.jpg', 'Wide shot of an empty Olympic-sized swimming pool'),
(4, 'mountain-bike.jpg', 'Cyclist navigating a steep dirt trail'),
(6, 'surf-break.jpg', 'Surfer catching a large wave at sunset'),
(7, 'gridiron-clash.jpg', 'American football players in a mid-game tackle'),
(8, 'yoga-zen.jpg', 'Athlete performing a headstand in a studio'),
(9, 'stadium-lights.jpg', 'Night view of a packed football stadium'),
(10, 'boxing-gloves.jpg', 'Still life of worn leather boxing gloves'),
(11, 'tennis-ace.jpg', 'Slow-motion capture of a tennis serve impact'),
(12, 'skate-park.jpg', 'Skateboarder performing a kickflip over a rail'),
(13, 'formula-one.jpg', 'Motion blur of an F1 car on a sharp turn'),
(14, 'climbing-chalk.jpg', 'Rock climber’s hands covered in white chalk'),
(15, 'golf-green.jpg', 'Close-up of a golf ball inches away from the hole'),
(16, 'archery-focus.jpg', 'Close-up of an archer aiming at the target'),
(17, 'ice-hockey.jpg', 'Goalkeeper blocking a puck on the ice'),
(18, 'volleyball-spike.jpg', 'Beach volleyball player hitting the ball over the net'),
(19, 'weightlifter.jpg', 'Athlete lifting a heavy barbell in a gym'),
(20, 'badminton-smash.jpg', 'Player in mid-air for a powerful badminton smash'),
(21, 'soccer-goal.jpg', 'Ball hitting the back of the net in slow motion'),
(22, 'rugby-scrum.jpg', 'Aerial view of a rugby scrum formation'),
(23, 'gymnastics-rings.jpg', 'Gymnast performing a strength move on the rings'),
(24, 'e-sports-arena.jpg', 'Professional gamers on stage during a tournament');

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `id` int(11) NOT NULL,
  `forename` varchar(254) NOT NULL,
  `surname` varchar(254) NOT NULL,
  `email` varchar(254) NOT NULL,
  `password` varchar(254) NOT NULL,
  `joined` timestamp NOT NULL DEFAULT current_timestamp(),
  `picture` varchar(254) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`id`, `forename`, `surname`, `email`, `password`, `joined`, `picture`) VALUES
(1, 'Mervin', 'Silverio', 'merv.pro@eg.link', 'sp0rt-v1ctory-2026', '2026-01-10 00:30:15', 'jordan-dunk.jpg'),
(2, 'Magoo', 'Morgan', 'amorgan.striker@eg.link', 'f4st-r1un-7721', '2026-02-15 06:22:10', NULL),
(3, 'Quinito', 'Henson', 'quin.ace@eg.link', 'sm4sh-court-990', '2026-03-01 01:45:33', 'keiko-serve.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `image`
--
ALTER TABLE `image`
  ADD PRIMARY KEY (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
