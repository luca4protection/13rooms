# 📘 Booking Database – Raum- und Buchungsmanagement (MySQL + Docker)

Dieses Projekt stellt ein vollständiges MySQL-Datenbankschema für ein **Raum- und Buchungssystem** bereit.  

Alle Bestandteile des Projekts werden mit **Docker-Compose** gestartet und automatisch mit allen Tabellen, Beziehungen und Beispieldaten initialisiert.

Die Datenbank wird in **MySQL** realisiert
Ein **Adminer**-Container ermöglicht eine einfache Weboberfläche zur Verwaltung der Datenbank.

Benötigt werden eine Internetverbindung und [Docker](https://docs.docker.com/get-started/get-docker/).

## ⚙️ 1. Installation & Start
```bash
git clone https://gitlab.lrz.de/luca.ernemann/raumbuchung.git
cd raumbuchung
```

### 2. 🌍 Umgebungsvariablen anpassen

Bearbeite `.env`:

```env
MYSQL_ROOT_PASSWORD=change_me_now
MYSQL_DATABASE=booking
MYSQL_USER=booking_user
MYSQL_PASSWORD=change_me_too
TZ=Europe/Berlin
```

### 3. 💻 Container starten

```bash
docker compose up -d
```

### 4. 📋 Prüfen, ob alles läuft

```bash
docker ps
```

MySQL läuft auf Port  **3306** , Adminer auf  **8080** .

---

## 🌐 Datenbank-Zugriff über Adminer

1. Öffne [http://localhost:8080](http://localhost:8080)
2. Logge dich mit den Login-Daten aus db/env an

---

## 🗄️ Backup & Restore

### Backup erstellen:

```bash
docker exec booking-db sh -c 'mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"' > backup.sql
```

### Backup wiederherstellen:

```bash
docker exec -i booking-db sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"' < backup.sql
```

---

## 🧩 Tabellenübersicht für die Datenbank

| Tabelle                    | Zweck                                                |
| -------------------------- | ---------------------------------------------------- |
| `user`                   | Nutzerverwaltung                                     |
| `room`                   | Räume mit Kapazitäten                              |
| `booking_status`         | Statusdefinitionen (requested, confirmed, cancelled) |
| `booking`                | Haupttabelle für Buchungen                          |
| `booking_participant`    | Teilnehmer einer Buchung                             |
| `recurring_booking`      | Wiederkehrende Termine                               |
| `booking_status_history` | Historie von Statusänderungen (optional)            |

---

## 🔒 Sicherheit

* **Ändere alle Passwörter in `env`-Dateien** vor dem ersten Start.
* Der MySQL-Port (3306) sollte nur lokal erreichbar sein.
* Für Produktion: SSL-Verbindungen aktivieren oder über VPN absichern.

---

## 🧰 Nützliche Docker-Kommandos

Container stoppen:

```bash
docker compose down
```

Container neu starten (mit Daten behalten):

```bash
docker compose up -d
```

Container + Daten löschen:

```bash
docker compose down -v
```

Logs anzeigen:

```bash
docker compose logs -f db
```
