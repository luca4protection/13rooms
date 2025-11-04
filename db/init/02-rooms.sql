USE 13rooms;

SET NAMES utf8mb4;

INSERT INTO `room` (`id`, `name`, `capacity`, `status`, `location`, `amenities`, `icon`) VALUES
(1,	'Eventraum',	50,	'active',	'Erdgeschoss',	'[\"Projektor\", \"Sitzplätze\"]',	'meeting_room'),
(2,	'Nachbarschaftscafé',	30,	'active',	'Erdgeschoss',	'[\"Kaffeemaschine\"]',	'meeting_room'),
(3,	'Maker-Space',	30,	'active',	'Erdgeschoss',	'[\"3D-Drucker\", \"USB-C Charging\"]',	'lightbulb'),
(4,	'Seminarraum',	30,	'active',	'1. Obergeschoss',	'[\"Projektor\", \"Whiteboard\", \"Audio\", \"USB-C Charging\"]',	'meeting_room'),
(5,	'Computerraum',	20,	'active',	'1. Obergeschoss',	'[\"Projektor\", \"USB-C Charging\"]',	'meeting_room'),
(6,	'Medienraum',	8,	'active',	'1. Obergeschoss',	'[\"Projektor\", \"Audio\"]',	'meeting_room'),
(7,	'Frauen- und Mädchenraum',	12,	'active',	'1. Obergeschoss',	'[\"Ruhezonen-Licht\", \"Audio\", \"USB-C Charging\"]',	'meeting_room'),
(8,	'Nachbarschaftsraum',	15,	'active',	'1. Obergeschoss',	'[\"Whiteboard\"]',	'meeting_room'),
(9,	'Beratungsraum',	8,	'active',	'1. Obergeschoss',	'[\"Höhenverstellbare Tische\"]',	'business'),
(10,	'HeyAlter! Raum',	4,	'active',	'1. Obergeschoss',	'[\"USB-C Charging\", \"Whiteboard\"]',	'meeting_room'),
(11,	'Werkstatt',	12,	'active',	'Erdgeschoss',	'[\"Whiteboard\"]',	'lightbulb');
