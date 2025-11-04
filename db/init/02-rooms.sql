USE 13rooms;

SET NAMES utf8mb4;

INSERT INTO `room` (`id`, `name`, `capacity`, `status`, `location`, `amenities`, `icon`) VALUES
(1,	'Eventraum',	50,	'Available',	'Erdgeschoss',	'[\"Projektor\"]',	'meeting_room'),
(2,	'Nachbarschaftscafé',	30,	'Available',	'Erdgeschoss',	'[]',	'meeting_room'),
(3,	'Maker-Space',	30,	'Available',	'Erdgeschoss',	'[\"USB-C Charging\"]',	'lightbulb'),
(4,	'Seminarraum',	30,	'Available',	'1. Obergeschoss',	'[\"Projektor\", \"Whiteboard\", \"USB-C Charging\"]',	'meeting_room'),
(5,	'Computerraum',	20,	'Available',	'1. Obergeschoss',	'[\"Höhenverstellbare Tische\", \"USB-C Charging\"]',	'meeting_room'),
(6,	'Medienraum',	8,	'Available',	'1. Obergeschoss',	'[\"Projektor\", \"Bildschirm\"]',	'meeting_room'),
(7,	'Frauen- und Mädchenraum',	12,	'Available',	'1. Obergeschoss',	'[\"Ruhezonen-Licht\", \"USB-C Charging\"]',	'meeting_room'),
(8,	'Nachbarschaftsraum',	15,	'Available',	'1. Obergeschoss',	'[\"Whiteboard\"]',	'meeting_room'),
(9,	'Beratungsraum',	8,	'Available',	'1. Obergeschoss',	'[\"Höhenverstellbare Tische\"]',	'business'),
(10,	'HeyAlter! Raum',	4,	'Available',	'1. Obergeschoss',	'[\"USB-C Charging\", \"Whiteboard\"]',	'meeting_room'),
(11,	'Werkstatt',	12,	'Available',	'Erdgeschoss',	'[\"Whiteboard\"]',	'lightbulb');
