-- Datenbank setzen
CREATE DATABASE IF NOT EXISTS `13rooms` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `13rooms`;

-- 1. Nutzerverwaltung
CREATE TABLE `user` (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  given_name VARCHAR(100),
  email VARCHAR(100) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  phone VARCHAR(50),
  role VARCHAR(50) DEFAULT 'guest',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Raumverwaltung
CREATE TABLE room (
  id INT AUTO_INCREMENT PRIMARY KEY,
  room_number VARCHAR(100) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  capacity INT CHECK (capacity > 0),
  recommended_capacity INT CHECK (recommended_capacity >= 0),
  available BOOLEAN DEFAULT TRUE,
  INDEX idx_room_available (available),
  INDEX idx_room_capacity (capacity)
) ENGINE=InnoDB;

-- 3. Buchungsstatus
CREATE TABLE booking_status (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE DEFAULT 'requested'
) ENGINE=InnoDB;

-- 4. Buchungen
CREATE TABLE booking (
  id INT AUTO_INCREMENT PRIMARY KEY,
  room_id INT NOT NULL,
  user_id INT NOT NULL,
  status_id INT NOT NULL,
  start_time DATETIME NOT NULL,
  end_time DATETIME NOT NULL,
  purpose TEXT,
  max_participants INT CHECK (max_participants > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  joinable BOOLEAN DEFAULT FALSE,
  INDEX idx_booking_room_time (room_id, start_time, end_time),
  CONSTRAINT fk_booking_room FOREIGN KEY (room_id) REFERENCES room(id),
  CONSTRAINT fk_booking_user FOREIGN KEY (user_id) REFERENCES `user`(id),
  CONSTRAINT fk_booking_status FOREIGN KEY (status_id) REFERENCES booking_status(id),
  CHECK (end_time > start_time)
) ENGINE=InnoDB;

-- 5. Teilnahme an Buchungen
CREATE TABLE booking_participant (
  id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  user_id INT NOT NULL,
  status_id INT,
  joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  role VARCHAR(50) DEFAULT 'participant',
  UNIQUE KEY unique_booking_user (booking_id, user_id),
  CONSTRAINT fk_bp_booking FOREIGN KEY (booking_id) REFERENCES booking(id) ON DELETE CASCADE,
  CONSTRAINT fk_bp_user FOREIGN KEY (user_id) REFERENCES `user`(id) ON DELETE CASCADE,
  CONSTRAINT fk_bp_status FOREIGN KEY (status_id) REFERENCES booking_status(id)
) ENGINE=InnoDB;

-- 6. Wiederkehrende Buchungen
CREATE TABLE recurring_booking (
  id INT AUTO_INCREMENT PRIMARY KEY,
  room_id INT NOT NULL,
  user_id INT NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  day_of_week INT NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  CHECK (end_date >= start_date),
  CONSTRAINT fk_rb_room FOREIGN KEY (room_id) REFERENCES room(id),
  CONSTRAINT fk_rb_user FOREIGN KEY (user_id) REFERENCES `user`(id)
) ENGINE=InnoDB;

-- 7. Statushistorie (optional)
CREATE TABLE booking_status_history (
  id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  status_id INT NOT NULL,
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  changed_by INT,
  CONSTRAINT fk_bsh_booking FOREIGN KEY (booking_id) REFERENCES booking(id) ON DELETE CASCADE,
  CONSTRAINT fk_bsh_status FOREIGN KEY (status_id) REFERENCES booking_status(id),
  CONSTRAINT fk_bsh_user FOREIGN KEY (changed_by) REFERENCES `user`(id)
) ENGINE=InnoDB;
