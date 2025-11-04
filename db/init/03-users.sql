USE 13rooms;

SET NAMES utf8mb4;

INSERT INTO `user` (`id`, `email`, `firstname`, `surname`, `password`, `role`) VALUES
(1,	'admin@passage13.de',	'Admin',	'Passage13',	'$2y$10$e0NRG4k7QxJ5E6Z1ZCqM8uJ8hG1Fh8u9Zz1G6J8eK8eK8eK8eK8e',	'admin'),
(2,	'guest@example.org',	'Guest',	'User',	'$2y$10$e0NRG4k7QxJ5E6Z1ZCqM8uJ8hG1Fh8u9Zz1G6J8eK8eK8eK8eK8e',	'guest');