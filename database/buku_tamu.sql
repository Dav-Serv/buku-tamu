-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 03, 2025 at 05:11 AM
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
-- Database: `buku_tamu`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel_cache_captcha_00b9c7b9089d4dbfdd5660ec538835b9', 'a:9:{i:0;s:1:\"2\";i:1;s:1:\"h\";i:2;s:1:\"z\";i:3;s:1:\"g\";i:4;s:1:\"q\";i:5;s:1:\"b\";i:6;s:1:\"b\";i:7;s:1:\"g\";i:8;s:1:\"m\";}', 1748780516),
('laravel_cache_captcha_00fcdf871f6269ee547c3ee9189d9194', 's:9:\"14 + 7 = \";', 1748794224),
('laravel_cache_captcha_0458aa310ad0e4f3b2f81e38a8f371c7', 's:9:\"19 + 4 = \";', 1748920133),
('laravel_cache_captcha_04a1e215d32b24626bef51fe4632c489', 'a:9:{i:0;s:1:\"p\";i:1;s:1:\"u\";i:2;s:1:\"z\";i:3;s:1:\"e\";i:4;s:1:\"7\";i:5;s:1:\"b\";i:6;s:1:\"t\";i:7;s:1:\"p\";i:8;s:1:\"r\";}', 1748754560),
('laravel_cache_captcha_084e57bc86b71d6762d6733b94c39d8d', 's:9:\"14 + 7 = \";', 1748794687),
('laravel_cache_captcha_09bde0f668e2cac8c431bb8abf44abe4', 'a:9:{i:0;s:1:\"2\";i:1;s:1:\"6\";i:2;s:1:\"r\";i:3;s:1:\"q\";i:4;s:1:\"y\";i:5;s:1:\"z\";i:6;s:1:\"r\";i:7;s:1:\"x\";i:8;s:1:\"n\";}', 1748781011),
('laravel_cache_captcha_0ab6b812c6f4c9bce295cbf62bff69c8', 'a:9:{i:0;s:1:\"e\";i:1;s:1:\"z\";i:2;s:1:\"j\";i:3;s:1:\"e\";i:4;s:1:\"c\";i:5;s:1:\"g\";i:6;s:1:\"7\";i:7;s:1:\"h\";i:8;s:1:\"m\";}', 1748781053),
('laravel_cache_captcha_0b5a4656487774b722fcf79eabe617be', 's:9:\"15 + 9 = \";', 1748919547),
('laravel_cache_captcha_0bc61000442336cde61e22332c76601d', 'a:9:{i:0;s:1:\"h\";i:1;s:1:\"g\";i:2;s:1:\"x\";i:3;s:1:\"t\";i:4;s:1:\"u\";i:5;s:1:\"9\";i:6;s:1:\"c\";i:7;s:1:\"q\";i:8;s:1:\"b\";}', 1748758880),
('laravel_cache_captcha_14d18a409db177d398803b7589653331', 'a:9:{i:0;s:1:\"j\";i:1;s:1:\"y\";i:2;s:1:\"m\";i:3;s:1:\"7\";i:4;s:1:\"8\";i:5;s:1:\"j\";i:6;s:1:\"b\";i:7;s:1:\"m\";i:8;s:1:\"p\";}', 1748781000),
('laravel_cache_captcha_1b950f09041320be4a740ff8a68748dd', 's:9:\"14 + 3 = \";', 1748819034),
('laravel_cache_captcha_1c761143135411899e1b3b03bcab7953', 'a:9:{i:0;s:1:\"a\";i:1;s:1:\"n\";i:2;s:1:\"e\";i:3;s:1:\"y\";i:4;s:1:\"u\";i:5;s:1:\"j\";i:6;s:1:\"b\";i:7;s:1:\"e\";i:8;s:1:\"f\";}', 1748780321),
('laravel_cache_captcha_2bdd60a37bcd0a211a1136da9375d249', 's:9:\"23 + 8 = \";', 1748818991),
('laravel_cache_captcha_2dc708382c91002f30545c6ce2fea9da', 'a:9:{i:0;s:1:\"u\";i:1;s:1:\"4\";i:2;s:1:\"y\";i:3;s:1:\"6\";i:4;s:1:\"x\";i:5;s:1:\"h\";i:6;s:1:\"x\";i:7;s:1:\"h\";i:8;s:1:\"9\";}', 1748781166),
('laravel_cache_captcha_2def3e7b2d82360dcdb6484e26630873', 's:9:\"26 + 9 = \";', 1748819048),
('laravel_cache_captcha_2efc2e70c5942ec7b17fc76276461d5a', 'a:9:{i:0;s:1:\"8\";i:1;s:1:\"h\";i:2;s:1:\"3\";i:3;s:1:\"a\";i:4;s:1:\"c\";i:5;s:1:\"j\";i:6;s:1:\"j\";i:7;s:1:\"r\";i:8;s:1:\"z\";}', 1748754764),
('laravel_cache_captcha_2f6e289d6777b2bec0509745a8213dc6', 'a:9:{i:0;s:1:\"h\";i:1;s:1:\"c\";i:2;s:1:\"e\";i:3;s:1:\"a\";i:4;s:1:\"z\";i:5;s:1:\"x\";i:6;s:1:\"m\";i:7;s:1:\"x\";i:8;s:1:\"b\";}', 1748754585),
('laravel_cache_captcha_303d5856f2eec4f49b2f71f7a669b467', 's:9:\"16 + 1 = \";', 1748920276),
('laravel_cache_captcha_31f35684e70a26a95e2bd8d55c755611', 's:9:\"19 + 8 = \";', 1748781216),
('laravel_cache_captcha_359f2a31ad42198742601a9b32bb7233', 's:9:\"15 + 4 = \";', 1748794393),
('laravel_cache_captcha_374b183465b00667fa8410226452b3a0', 'a:9:{i:0;s:1:\"4\";i:1;s:1:\"x\";i:2;s:1:\"z\";i:3;s:1:\"9\";i:4;s:1:\"n\";i:5;s:1:\"m\";i:6;s:1:\"n\";i:7;s:1:\"g\";i:8;s:1:\"b\";}', 1748754741),
('laravel_cache_captcha_3882391dfd6fe390b61fdac74bc8509e', 'a:9:{i:0;s:1:\"p\";i:1;s:1:\"n\";i:2;s:1:\"p\";i:3;s:1:\"2\";i:4;s:1:\"e\";i:5;s:1:\"2\";i:6;s:1:\"9\";i:7;s:1:\"a\";i:8;s:1:\"r\";}', 1748779857),
('laravel_cache_captcha_391d145d1359076057e61b62d6b619b1', 's:9:\"17 + 3 = \";', 1748865439),
('laravel_cache_captcha_3c032090438267a4fed38c29b3192a18', 's:9:\"11 + 6 = \";', 1748794705),
('laravel_cache_captcha_3dddaad7fada35298082ab2ce894e228', 'a:9:{i:0;s:1:\"2\";i:1;s:1:\"j\";i:2;s:1:\"m\";i:3;s:1:\"b\";i:4;s:1:\"2\";i:5;s:1:\"9\";i:6;s:1:\"c\";i:7;s:1:\"m\";i:8;s:1:\"t\";}', 1748781056),
('laravel_cache_captcha_3ded11f44eeff27b9396c9a40b28bf61', 's:9:\"30 + 7 = \";', 1748794655),
('laravel_cache_captcha_4035ff4263cc7f1d58cb78057788739a', 'a:9:{i:0;s:1:\"h\";i:1;s:1:\"n\";i:2;s:1:\"e\";i:3;s:1:\"j\";i:4;s:1:\"z\";i:5;s:1:\"e\";i:6;s:1:\"q\";i:7;s:1:\"d\";i:8;s:1:\"x\";}', 1748780372),
('laravel_cache_captcha_403f343e9d3593b504edd0553bf3c1d7', 's:9:\"20 + 4 = \";', 1748794237),
('laravel_cache_captcha_411ac70d9a757f510372ce688924f338', 's:9:\"17 + 4 = \";', 1748886331),
('laravel_cache_captcha_43d76068b6f49820407307d73e92d9c7', 's:9:\"11 + 3 = \";', 1748865287),
('laravel_cache_captcha_4a6f50e14f97f10a5699367f0bada5b7', 'a:9:{i:0;s:1:\"t\";i:1;s:1:\"h\";i:2;s:1:\"a\";i:3;s:1:\"f\";i:4;s:1:\"x\";i:5;s:1:\"x\";i:6;s:1:\"n\";i:7;s:1:\"6\";i:8;s:1:\"h\";}', 1748780698),
('laravel_cache_captcha_4df4057fc2fbc5c6b284935777cd8290', 'a:9:{i:0;s:1:\"n\";i:1;s:1:\"b\";i:2;s:1:\"j\";i:3;s:1:\"g\";i:4;s:1:\"7\";i:5;s:1:\"b\";i:6;s:1:\"t\";i:7;s:1:\"3\";i:8;s:1:\"j\";}', 1748780773),
('laravel_cache_captcha_4f933c470e0adaf478afc51e7ccaa45b', 's:9:\"23 + 4 = \";', 1748794374),
('laravel_cache_captcha_502a5500077e840ff36bc3811baa6169', 's:9:\"17 + 3 = \";', 1748885611),
('laravel_cache_captcha_50a5ae2bd0cc2a646ac82ad4aea76f64', 's:9:\"17 + 9 = \";', 1748884842),
('laravel_cache_captcha_53b79dd5e55f4e03a3b22362e69149d0', 's:9:\"12 + 5 = \";', 1748865545),
('laravel_cache_captcha_544126ea7ffdf188eebba4497c65f321', 'a:9:{i:0;s:1:\"y\";i:1;s:1:\"u\";i:2;s:1:\"j\";i:3;s:1:\"z\";i:4;s:1:\"u\";i:5;s:1:\"g\";i:6;s:1:\"8\";i:7;s:1:\"f\";i:8;s:1:\"b\";}', 1748781180),
('laravel_cache_captcha_5816d3fa4639be65877240ff8a966074', 'a:9:{i:0;s:1:\"b\";i:1;s:1:\"p\";i:2;s:1:\"d\";i:3;s:1:\"x\";i:4;s:1:\"m\";i:5;s:1:\"m\";i:6;s:1:\"c\";i:7;s:1:\"r\";i:8;s:1:\"r\";}', 1748754706),
('laravel_cache_captcha_5a51a2a198bb14a6bc6c95cbf33c9b4d', 'a:9:{i:0;s:1:\"e\";i:1;s:1:\"a\";i:2;s:1:\"q\";i:3;s:1:\"y\";i:4;s:1:\"z\";i:5;s:1:\"4\";i:6;s:1:\"q\";i:7;s:1:\"z\";i:8;s:1:\"8\";}', 1748767459),
('laravel_cache_captcha_5d4f02aedca7d825a74fb262a5b66cca', 's:9:\"18 + 8 = \";', 1748794141),
('laravel_cache_captcha_5d637036217060433d87700605057f80', 'a:9:{i:0;s:1:\"t\";i:1;s:1:\"6\";i:2;s:1:\"u\";i:3;s:1:\"9\";i:4;s:1:\"4\";i:5;s:1:\"a\";i:6;s:1:\"x\";i:7;s:1:\"y\";i:8;s:1:\"7\";}', 1748767414),
('laravel_cache_captcha_5fa6611200a5644ac96c3b235de899fc', 'a:9:{i:0;s:1:\"a\";i:1;s:1:\"g\";i:2;s:1:\"7\";i:3;s:1:\"a\";i:4;s:1:\"n\";i:5;s:1:\"m\";i:6;s:1:\"x\";i:7;s:1:\"b\";i:8;s:1:\"3\";}', 1748767469),
('laravel_cache_captcha_5fa72099e0b9c8bfda88cd1e9f78316b', 's:9:\"16 + 9 = \";', 1748794434),
('laravel_cache_captcha_604a1b7d48d400a07b2f052379a4ce9b', 'a:9:{i:0;s:1:\"e\";i:1;s:1:\"8\";i:2;s:1:\"d\";i:3;s:1:\"g\";i:4;s:1:\"9\";i:5;s:1:\"x\";i:6;s:1:\"3\";i:7;s:1:\"t\";i:8;s:1:\"c\";}', 1748767403),
('laravel_cache_captcha_677cd59f9e00e0416146bd7aa1c66625', 's:9:\"23 + 5 = \";', 1748794262),
('laravel_cache_captcha_6a6d0f33ca11e16055e96820dc9170ee', 'a:9:{i:0;s:1:\"7\";i:1;s:1:\"2\";i:2;s:1:\"u\";i:3;s:1:\"x\";i:4;s:1:\"b\";i:5;s:1:\"8\";i:6;s:1:\"p\";i:7;s:1:\"t\";i:8;s:1:\"r\";}', 1748780919),
('laravel_cache_captcha_6bc589dfc9c0ffb5d053fe6b2df0f496', 's:9:\"23 + 2 = \";', 1748794671),
('laravel_cache_captcha_7456fc1c3c2f76e40c46021f18c364f1', 's:9:\"28 + 9 = \";', 1748794268),
('laravel_cache_captcha_74f08f4a4f4ea91151f68ea137985825', 'a:9:{i:0;s:1:\"b\";i:1;s:1:\"r\";i:2;s:1:\"3\";i:3;s:1:\"m\";i:4;s:1:\"c\";i:5;s:1:\"q\";i:6;s:1:\"d\";i:7;s:1:\"g\";i:8;s:1:\"x\";}', 1748778963),
('laravel_cache_captcha_79e98c36b09d1f5ba5e40f05a7b866b5', 'a:9:{i:0;s:1:\"r\";i:1;s:1:\"4\";i:2;s:1:\"u\";i:3;s:1:\"h\";i:4;s:1:\"a\";i:5;s:1:\"g\";i:6;s:1:\"g\";i:7;s:1:\"e\";i:8;s:1:\"c\";}', 1748780380),
('laravel_cache_captcha_7cbe7b13a46330949f1da51d5690f60d', 'a:9:{i:0;s:1:\"b\";i:1;s:1:\"q\";i:2;s:1:\"r\";i:3;s:1:\"h\";i:4;s:1:\"a\";i:5;s:1:\"a\";i:6;s:1:\"x\";i:7;s:1:\"7\";i:8;s:1:\"h\";}', 1748780330),
('laravel_cache_captcha_7e51ce2775d7a90f9ccf652182c978f6', 'a:9:{i:0;s:1:\"h\";i:1;s:1:\"d\";i:2;s:1:\"q\";i:3;s:1:\"a\";i:4;s:1:\"p\";i:5;s:1:\"y\";i:6;s:1:\"8\";i:7;s:1:\"n\";i:8;s:1:\"m\";}', 1748767439),
('laravel_cache_captcha_7ea776e3aa2ed006e9e79b17d9c8a493', 'a:9:{i:0;s:1:\"n\";i:1;s:1:\"j\";i:2;s:1:\"c\";i:3;s:1:\"x\";i:4;s:1:\"a\";i:5;s:1:\"x\";i:6;s:1:\"e\";i:7;s:1:\"j\";i:8;s:1:\"n\";}', 1748754645),
('laravel_cache_captcha_8237fca7d8ad471885e0b46d3814f686', 's:9:\"20 + 6 = \";', 1748843509),
('laravel_cache_captcha_871e6dc2315fec1b2550cf3f28d1932f', 'a:9:{i:0;s:1:\"f\";i:1;s:1:\"3\";i:2;s:1:\"3\";i:3;s:1:\"x\";i:4;s:1:\"b\";i:5;s:1:\"y\";i:6;s:1:\"7\";i:7;s:1:\"c\";i:8;s:1:\"a\";}', 1748780910),
('laravel_cache_captcha_8a8a18f31541f106b2ce2444e50dd4cd', 'a:9:{i:0;s:1:\"d\";i:1;s:1:\"7\";i:2;s:1:\"j\";i:3;s:1:\"f\";i:4;s:1:\"t\";i:5;s:1:\"u\";i:6;s:1:\"p\";i:7;s:1:\"u\";i:8;s:1:\"q\";}', 1748760043),
('laravel_cache_captcha_8aa4d8692a75d8cd554e4dab88a2e814', 's:9:\"23 + 5 = \";', 1748794526),
('laravel_cache_captcha_8c0609e623147e5a043b11097410a80f', 'a:9:{i:0;s:1:\"f\";i:1;s:1:\"n\";i:2;s:1:\"g\";i:3;s:1:\"n\";i:4;s:1:\"n\";i:5;s:1:\"j\";i:6;s:1:\"d\";i:7;s:1:\"y\";i:8;s:1:\"g\";}', 1748780522),
('laravel_cache_captcha_8d6df79beb83aa055032fbae296c0b67', 'a:9:{i:0;s:1:\"n\";i:1;s:1:\"f\";i:2;s:1:\"r\";i:3;s:1:\"y\";i:4;s:1:\"h\";i:5;s:1:\"t\";i:6;s:1:\"n\";i:7;s:1:\"4\";i:8;s:1:\"e\";}', 1748754805),
('laravel_cache_captcha_8e0b93b739378aadec3cd6775b9fab9e', 'a:9:{i:0;s:1:\"j\";i:1;s:1:\"d\";i:2;s:1:\"e\";i:3;s:1:\"y\";i:4;s:1:\"a\";i:5;s:1:\"t\";i:6;s:1:\"4\";i:7;s:1:\"j\";i:8;s:1:\"a\";}', 1748781169),
('laravel_cache_captcha_9306ea1ae4ffa7cff569a1341b864dac', 'a:9:{i:0;s:1:\"g\";i:1;s:1:\"z\";i:2;s:1:\"f\";i:3;s:1:\"6\";i:4;s:1:\"b\";i:5;s:1:\"b\";i:6;s:1:\"c\";i:7;s:1:\"e\";i:8;s:1:\"m\";}', 1748781172),
('laravel_cache_captcha_9321a0101c7d2fc9f1a9b98f9c7e7d4a', 's:9:\"30 + 4 = \";', 1748794369),
('laravel_cache_captcha_9578bdfd217afd9dc92d2baf5e95d1d7', 'a:9:{i:0;s:1:\"u\";i:1;s:1:\"8\";i:2;s:1:\"r\";i:3;s:1:\"x\";i:4;s:1:\"a\";i:5;s:1:\"d\";i:6;s:1:\"j\";i:7;s:1:\"g\";i:8;s:1:\"3\";}', 1748781065),
('laravel_cache_captcha_97fa11de1352e29b7b4c173bc93b8deb', 'a:9:{i:0;s:1:\"d\";i:1;s:1:\"z\";i:2;s:1:\"c\";i:3;s:1:\"a\";i:4;s:1:\"3\";i:5;s:1:\"b\";i:6;s:1:\"u\";i:7;s:1:\"d\";i:8;s:1:\"n\";}', 1748780751),
('laravel_cache_captcha_9bc831b3ff667f48249c601fa3147ba4', 'a:9:{i:0;s:1:\"4\";i:1;s:1:\"y\";i:2;s:1:\"q\";i:3;s:1:\"y\";i:4;s:1:\"9\";i:5;s:1:\"c\";i:6;s:1:\"7\";i:7;s:1:\"j\";i:8;s:1:\"e\";}', 1748767335),
('laravel_cache_captcha_9e7b6442a2cfa1ac9fea3bb269d75dcd', 's:9:\"11 + 1 = \";', 1748818967),
('laravel_cache_captcha_9fb8495d602bf8cc875f2d142089063a', 's:9:\"24 + 2 = \";', 1748781217),
('laravel_cache_captcha_a446addebdb8b56557ab268a4d601524', 's:9:\"26 + 3 = \";', 1748794275),
('laravel_cache_captcha_a7a860fcfc2ea68746c6e77ff6d85095', 's:9:\"14 + 4 = \";', 1748781215),
('laravel_cache_captcha_ab504524599387818f725b3c2386e05c', 'a:9:{i:0;s:1:\"3\";i:1;s:1:\"9\";i:2;s:1:\"c\";i:3;s:1:\"e\";i:4;s:1:\"r\";i:5;s:1:\"8\";i:6;s:1:\"z\";i:7;s:1:\"z\";i:8;s:1:\"p\";}', 1748780520),
('laravel_cache_captcha_abf913e5cb16fce5d85876949e0aa9a6', 'a:9:{i:0;s:1:\"g\";i:1;s:1:\"f\";i:2;s:1:\"d\";i:3;s:1:\"m\";i:4;s:1:\"x\";i:5;s:1:\"p\";i:6;s:1:\"4\";i:7;s:1:\"a\";i:8;s:1:\"u\";}', 1748767426),
('laravel_cache_captcha_ae2b2d74d46fbd9163ffe590abadd00f', 's:9:\"15 + 8 = \";', 1748920258),
('laravel_cache_captcha_b478a595c69bc30d0ae97a684e1c2053', 'a:9:{i:0;s:1:\"x\";i:1;s:1:\"c\";i:2;s:1:\"d\";i:3;s:1:\"r\";i:4;s:1:\"b\";i:5;s:1:\"x\";i:6;s:1:\"t\";i:7;s:1:\"j\";i:8;s:1:\"8\";}', 1748779587),
('laravel_cache_captcha_b4e689965216d7090a8f6d156c35273b', 'a:9:{i:0;s:1:\"6\";i:1;s:1:\"z\";i:2;s:1:\"c\";i:3;s:1:\"g\";i:4;s:1:\"y\";i:5;s:1:\"b\";i:6;s:1:\"3\";i:7;s:1:\"z\";i:8;s:1:\"p\";}', 1748754851),
('laravel_cache_captcha_b6119e83dbd7ee0bea9049992efe8984', 'a:9:{i:0;s:1:\"j\";i:1;s:1:\"h\";i:2;s:1:\"f\";i:3;s:1:\"b\";i:4;s:1:\"r\";i:5;s:1:\"u\";i:6;s:1:\"r\";i:7;s:1:\"g\";i:8;s:1:\"d\";}', 1748758875),
('laravel_cache_captcha_ba5974fd23f2a19a1540e1c657014181', 's:9:\"23 + 3 = \";', 1748794577),
('laravel_cache_captcha_be2be8500184dfadb77d9602bf442389', 'a:9:{i:0;s:1:\"m\";i:1;s:1:\"p\";i:2;s:1:\"y\";i:3;s:1:\"r\";i:4;s:1:\"e\";i:5;s:1:\"c\";i:6;s:1:\"f\";i:7;s:1:\"t\";i:8;s:1:\"j\";}', 1748779131),
('laravel_cache_captcha_bec35051818d437ff481fcfe4ac24338', 's:9:\"26 + 2 = \";', 1748781214),
('laravel_cache_captcha_bf0ce2284bec3c5fc439d8855390f307', 'a:9:{i:0;s:1:\"b\";i:1;s:1:\"a\";i:2;s:1:\"y\";i:3;s:1:\"b\";i:4;s:1:\"u\";i:5;s:1:\"j\";i:6;s:1:\"r\";i:7;s:1:\"r\";i:8;s:1:\"f\";}', 1748779848),
('laravel_cache_captcha_c56b489cfe23d1912ce91a3fc82e9444', 'a:9:{i:0;s:1:\"m\";i:1;s:1:\"d\";i:2;s:1:\"a\";i:3;s:1:\"a\";i:4;s:1:\"e\";i:5;s:1:\"t\";i:6;s:1:\"r\";i:7;s:1:\"9\";i:8;s:1:\"z\";}', 1748781165),
('laravel_cache_captcha_c6e65f19cf9415b5e9faa3868c7c09a6', 's:9:\"11 + 9 = \";', 1748781158),
('laravel_cache_captcha_c96f702993a91210e8c78dffc01e6ad2', 's:9:\"19 + 7 = \";', 1748794283),
('laravel_cache_captcha_ceffc6888e9655bf501850285570f2b6', 's:9:\"17 + 1 = \";', 1748794277),
('laravel_cache_captcha_cf498c519ab0d6c83d3f95e7b4c4be75', 's:9:\"15 + 2 = \";', 1748793613),
('laravel_cache_captcha_d4fea9acf0b2823398f603bc1e44e64a', 's:9:\"17 + 1 = \";', 1748794515),
('laravel_cache_captcha_d721cdc8bf884353df63efbfd98a3ceb', 's:9:\"19 + 8 = \";', 1748794513),
('laravel_cache_captcha_d8363e643e985539f7b342cf41062310', 'a:9:{i:0;s:1:\"u\";i:1;s:1:\"g\";i:2;s:1:\"m\";i:3;s:1:\"c\";i:4;s:1:\"y\";i:5;s:1:\"b\";i:6;s:1:\"r\";i:7;s:1:\"c\";i:8;s:1:\"d\";}', 1748754657),
('laravel_cache_captcha_db3c0ed558e8cce277a631841edbf42e', 'a:9:{i:0;s:1:\"c\";i:1;s:1:\"e\";i:2;s:1:\"f\";i:3;s:1:\"b\";i:4;s:1:\"z\";i:5;s:1:\"r\";i:6;s:1:\"z\";i:7;s:1:\"3\";i:8;s:1:\"j\";}', 1748780366),
('laravel_cache_captcha_e1371dbe4d7e6b73cad825aeaf4c29c1', 'a:9:{i:0;s:1:\"t\";i:1;s:1:\"8\";i:2;s:1:\"6\";i:3;s:1:\"e\";i:4;s:1:\"b\";i:5;s:1:\"u\";i:6;s:1:\"r\";i:7;s:1:\"u\";i:8;s:1:\"6\";}', 1748779919),
('laravel_cache_captcha_e358579ea59ca39152750889ad60b335', 'a:9:{i:0;s:1:\"g\";i:1;s:1:\"4\";i:2;s:1:\"y\";i:3;s:1:\"d\";i:4;s:1:\"m\";i:5;s:1:\"8\";i:6;s:1:\"h\";i:7;s:1:\"t\";i:8;s:1:\"n\";}', 1748780521),
('laravel_cache_captcha_e3d7e57d2e2f075ec31802c34a9d52eb', 'a:9:{i:0;s:1:\"g\";i:1;s:1:\"f\";i:2;s:1:\"g\";i:3;s:1:\"e\";i:4;s:1:\"u\";i:5;s:1:\"x\";i:6;s:1:\"u\";i:7;s:1:\"p\";i:8;s:1:\"7\";}', 1748767448),
('laravel_cache_captcha_ea1f5488dd87f4d4c3da6649d0f84cce', 's:9:\"22 + 1 = \";', 1748885314),
('laravel_cache_captcha_ed83e71479d3ea0193ad548e99a50586', 'a:9:{i:0;s:1:\"b\";i:1;s:1:\"f\";i:2;s:1:\"z\";i:3;s:1:\"n\";i:4;s:1:\"7\";i:5;s:1:\"t\";i:6;s:1:\"f\";i:7;s:1:\"h\";i:8;s:1:\"7\";}', 1748780906),
('laravel_cache_captcha_ee6d989a654d8a9745da13d87dbf277e', 'a:9:{i:0;s:1:\"y\";i:1;s:1:\"p\";i:2;s:1:\"c\";i:3;s:1:\"x\";i:4;s:1:\"b\";i:5;s:1:\"x\";i:6;s:1:\"n\";i:7;s:1:\"7\";i:8;s:1:\"3\";}', 1748754615),
('laravel_cache_captcha_f1ae245fd7816c237ac8e1549b23ada8', 's:9:\"24 + 8 = \";', 1748794468),
('laravel_cache_captcha_f21e10638ea13e827a1bacae5b7089af', 'a:9:{i:0;s:1:\"j\";i:1;s:1:\"p\";i:2;s:1:\"d\";i:3;s:1:\"h\";i:4;s:1:\"f\";i:5;s:1:\"f\";i:6;s:1:\"9\";i:7;s:1:\"q\";i:8;s:1:\"a\";}', 1748754781),
('laravel_cache_captcha_f417666a03f6064ed873238b982e8ba5', 'a:9:{i:0;s:1:\"j\";i:1;s:1:\"4\";i:2;s:1:\"d\";i:3;s:1:\"h\";i:4;s:1:\"9\";i:5;s:1:\"n\";i:6;s:1:\"n\";i:7;s:1:\"j\";i:8;s:1:\"c\";}', 1748781177),
('laravel_cache_captcha_f570529caed4a6342a3af147ee86fd4b', 'a:9:{i:0;s:1:\"j\";i:1;s:1:\"n\";i:2;s:1:\"p\";i:3;s:1:\"q\";i:4;s:1:\"7\";i:5;s:1:\"x\";i:6;s:1:\"7\";i:7;s:1:\"e\";i:8;s:1:\"m\";}', 1748779818),
('laravel_cache_captcha_fad9c689c59969787368f9f94a858e67', 's:9:\"13 + 1 = \";', 1748794605),
('laravel_cache_captcha_fdb4c88df9ddf3121e54ef0d36df50b1', 'a:9:{i:0;s:1:\"n\";i:1;s:1:\"g\";i:2;s:1:\"9\";i:3;s:1:\"3\";i:4;s:1:\"p\";i:5;s:1:\"e\";i:6;s:1:\"f\";i:7;s:1:\"t\";i:8;s:1:\"u\";}', 1748779640),
('laravel_cache_captcha_fe8efd7c4f10612c4cfa4ffb6aff8c37', 'a:9:{i:0;s:1:\"3\";i:1;s:1:\"j\";i:2;s:1:\"m\";i:3;s:1:\"e\";i:4;s:1:\"t\";i:5;s:1:\"n\";i:6;s:1:\"m\";i:7;s:1:\"c\";i:8;s:1:\"a\";}', 1748781162);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `keperluans`
--

CREATE TABLE `keperluans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `hp` varchar(30) NOT NULL,
  `instansi` varchar(255) NOT NULL,
  `keperluan` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `keperluans`
--

INSERT INTO `keperluans` (`id`, `nama`, `hp`, `instansi`, `keperluan`, `created_at`, `updated_at`) VALUES
(1, 'Dava Rias Putratama', '088980840381', 'DavServ', 'Seminar', '2025-05-31 09:53:33', '2025-05-31 09:53:33'),
(2, 'ewdwedss', '0876', 'nlvdf', 'njnbfv', '2025-05-31 10:07:58', '2025-05-31 10:07:58'),
(3, 'Hervia Putri Fatimah', '3212312', 'dkjnsdkj', 'jdsjfhsd', '2025-05-31 10:08:18', '2025-05-31 10:08:18'),
(4, 'hshsbd', '+62 02746460410', 'hsbd', 'sdbj', '2025-05-31 10:24:22', '2025-05-31 10:24:22'),
(5, 'djkjhf', '0892632', 'djkfh', 'jdj', '2025-05-31 10:24:44', '2025-05-31 10:24:44'),
(6, 'cx', '08635565645', 'cvdcv', 'vdf', '2025-05-31 10:30:37', '2025-05-31 10:30:37'),
(7, 'ndbfjhf', '08682190826', 'eew', 'hweuwe', '2025-05-31 10:32:18', '2025-05-31 10:32:18'),
(8, 'dkjfdf', '0867520987', 'kjdsf', 'dnkfekr', '2025-05-31 10:35:03', '2025-05-31 10:35:03'),
(9, 'dwedwe', '6288980840381', 'kjdsf', 'dsfdfd', '2025-05-31 10:39:27', '2025-05-31 10:39:27'),
(10, 'Dara', '08972327634873', 'SMA', 'Study Tour', '2025-05-31 19:28:04', '2025-05-31 19:28:04'),
(11, 'efudhsd', '083743764324', 'hsdcvdj', 'udhfdvhgdfygv', '2025-05-31 19:28:35', '2025-05-31 19:28:35'),
(12, 'Dava rrrr', '089873467332', 'sadssd', 'dfsdfds', '2025-06-01 05:09:47', '2025-06-01 05:09:47'),
(13, 'dar', '088980840381', 'kdsj', 'jksnds', '2025-06-01 09:12:54', '2025-06-01 09:12:54');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_05_31_152112_create_keperluans_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('9uNAVWY1NFTsArpXagmzl3M3NyzZxxGE5L35QqEK', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:139.0) Gecko/20100101 Firefox/139.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSUlaeHlrUmp3SHBkQ2RZem5oQjJQdkZNNXNoUUw4c0NBeHBkaUVtaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jYXB0Y2hhL21hdGg/cmljSVZOSXU9Ijt9czo3OiJjYXB0Y2hhIjthOjM6e3M6OToic2Vuc2l0aXZlIjtiOjA7czozOiJrZXkiO3M6MzEyOiJleUpwZGlJNklqRm1PVVl5U3pNeGFrTXhTMjh2WmtOMlNHMTJLMUU5UFNJc0luWmhiSFZsSWpvaU1XdzRMMDlKYnpaSFpqWlJVRWR3UzJ4R1FrRnFOblprWjNkcGVscHZUMUpzZW5JNVpUVk5kWGhGYTBWUmNGTlBaekY1VnpJNFNEUk1UMGxJTmtOWlVVWmhjbEpQZVVkVVZ6bENNVEpKTW14U2RXdFJUbWRhVkZCd1oxRjJVVWd2TURoM0wyaHpOVk5YYWpBOUlpd2liV0ZqSWpvaU5HRTVaamxoWkRSaVlqQmhZelV6TkdRek56UTFOakprTkRZMU9EaGhaV0ZrTURjNVpEVm1abUUxT0RNM1pqVm1PVGswWWpBeU0yWTFORFprTmpnME5DSXNJblJoWnlJNklpSjkiO3M6NzoiZW5jcnlwdCI7YjoxO319', 1748886271),
('C9l9YTXPd76bO6uxu0bBN2zQiBI8e3j7yqdMHdsO', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:139.0) Gecko/20100101 Firefox/139.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFRWSWNjMTd0QmU2QmFwNjJQWndoUVFjM3FJQ3dKMGFvSEF6S2VySyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1748885359),
('dj58nyvrLOZPuSXCZpCivH34qsvQodhF9kB9uk71', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:139.0) Gecko/20100101 Firefox/139.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNHBjWU5QU3FyUWV4QTBhT3NhTUdKSWJpRjJVOXBMdlFzY1F2ZUdTeCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozMzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvY3JlYXRlIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyL2NyZWF0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1748885359),
('xlybIMNoLlmEmEr3b8QIdSMpqrlQZediabONJlfK', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:139.0) Gecko/20100101 Firefox/139.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaEk3Nkp1d1FaMlJYODQ1RW11bzQ2YXppamxybjQ4Vk9xY2llU1RaSCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jYXB0Y2hhL21hdGg/ZmpydXE0dUI9Ijt9czo3OiJjYXB0Y2hhIjthOjM6e3M6OToic2Vuc2l0aXZlIjtiOjA7czozOiJrZXkiO3M6MzEyOiJleUpwZGlJNklrWnZOMmhvV0d4YWJVbHhORTlFV1RCQ01sRlRXbEU5UFNJc0luWmhiSFZsSWpvaVlXZG1lVzVVZDFSclRYVlJSakZTYW5kVFZWWk1hMFpoWm13d2FYVkxaREZIYkRSRlFVdzJaRkp3ZWpSSFVrVTRaMjR5TTI5bVEybFBSbUZ4VUZoVVJHTjZlWFJ6WkhNemVUSkNURmRrTVhGQlN6Z3ZhV0pyVDNOc2RqVXlNMjk2Tkdkc1FWWlFhelZGZFhNOUlpd2liV0ZqSWpvaU16UTBZMlkwTkdJeE1tUXlNMkZpTldVNE5tWTNaVE14WkdZelpqQXhPV05tTldGa1pHVTBNakEwWW1NM01UQTBaRE0xTXpoa1lXVm1PVE00T1dJME1pSXNJblJoWnlJNklpSjkiO3M6NzoiZW5jcnlwdCI7YjoxO319', 1748920216);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','petugas') NOT NULL DEFAULT 'admin',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Dava Rias Putratama', 'dava@gmail.com', NULL, '$2y$12$wN476IIcRizyoSAJ1/197O09noFZzdantr.pV0GfLOW44KZ1DsfFW', 'admin', NULL, '2025-05-31 20:46:32', '2025-05-31 20:46:32'),
(3, 'Hervia Putri Fatimah', 'hervia@gmail.com', NULL, '$2y$12$QHT/Ru54MNqmkLQqQX.j1u59BjuLBDMMd1.9b5u7CMW3b9wD1BpxC', 'petugas', NULL, '2025-06-02 08:12:25', '2025-06-02 10:19:26'),
(8, 'Halo', 'halo@gmail.com', NULL, '$2y$12$7/TasVYyG.s20ecnDJGo5Ok2p5UGyAUIRv9.v4FO0seKzg2rCtEgu', 'admin', NULL, '2025-06-02 20:09:14', '2025-06-02 20:09:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `keperluans`
--
ALTER TABLE `keperluans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `keperluans`
--
ALTER TABLE `keperluans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
