USE 13rooms;

SET NAMES utf8mb4;

INSERT INTO `room` (`id`, `name`, `capacity`, `status`, `location`, `amenities`, `icon`) VALUES
(1,	'Eventbereich',	50,	'Available',	'',	'[\"Projektor\"]',	'meeting_room'),
(2,	'Nachbarschaftscafé',	30,	'Available',	'',	'[]',	'meeting_room'),
(3,	'Maker-Space',	30,	'Available',	'',	'[\"USB-C Charging\"]',	'lightbulb'),
(4,	'Seminarraum',	30,	'Available',	'',	'[\"Projektor\", \"Whiteboard\", \"USB-C Charging\"]',	'meeting_room'),
(5,	'Computerraum',	20,	'Available',	'',	'[\"Höhenverstellbare Tische\", \"USB-C Charging\"]',	'meeting_room'),
(6,	'Medienraum',	8,	'Available',	'',	'[\"Projektor\", \"Bildschirm\"]',	'meeting_room'),
(7,	'Mädchenraum',	12,	'Available',	'',	'[\"Ruhezonen-Licht\", \"USB-C Charging\"]',	'meeting_room'),
(8,	'Nachbarschaftsraum',	15,	'Available',	'',	'[\"Whiteboard\"]',	'meeting_room'),
(9,	'Beratungsraum',	8,	'Available',	'',	'[\"Höhenverstellbare Tische\"]',	'business'),
(10,	'HeyAlter! Raum',	4,	'Available',	'',	'[\"USB-C Charging\", \"Whiteboard\"]',	'meeting_room'),
(11,	'Werkstatt',	12,	'Available',	'',	'[\"Whiteboard\"]',	'lightbulb');
