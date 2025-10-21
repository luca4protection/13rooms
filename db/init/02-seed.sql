USE `13rooms`;

INSERT INTO booking_status (name) VALUES ('requested'), ('confirmed'), ('cancelled')
ON DUPLICATE KEY UPDATE name = VALUES(name);

INSERT INTO `user` (name, email, role) VALUES
  ('Admin', 'admin@example.com', 'admin'),
  ('Max Mustermann', 'max@example.com', 'member');

INSERT INTO room (room_number, name, description, capacity, recommended_capacity, available) VALUES
  ('A101', 'Konfi A', 'Konferenzraum Erdgeschoss', 12, 8, TRUE),
  ('B204', 'Seminar B', 'Seminarraum 2. OG', 30, 18, TRUE);
