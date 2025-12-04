![image](img/logo.png)

# 📘 13rooms – Raum- und Buchungsmanagement

Alle Bestandteile des Projekts werden mit **Docker-Compose** gestartet und automatisch mit allen Tabellen, Beziehungen und Beispieldaten initialisiert.

Das Webfrontend wurde mit **Angular** geschrieben und das Backend ist ein **NodeJS** Server.

Die Datenbank wird in **MySQL** realisiert.

![image](img/relational.png)

Ein **Adminer**-Container ermöglicht eine einfache Weboberfläche zur Verwaltung der Datenbank.

Benötigt werden eine Internetverbindung und [Docker](https://docs.docker.com/get-started/get-docker/).

## 🧑🏽‍💻 Entwickler

| LinkedIn         | [Eder, Moritz](https://www.linkedin.com/in/moritz-eder-7a1374304/) | [Ernemann, Luca](https://www.linkedin.com/in/luca-ernemann-86a00513a/) | [Lauberger, Maximilian](https://www.linkedin.com/in/maximilian-lauberger-5411362a9/) | [Luck, Martin](https://www.linkedin.com/in/martin-luck/) | [Uslu, Ali](https://www.linkedin.com/in/ali-u-2a7009265/) |
| ---------------- | --------------------------------------------------------------- | ------------------------------------------------------------------- | --------------------------------------------------------------------------------- | ----------------------------------------------------- | ------------------------------------------------------ |
| **Github** | [@gitmeder](https://github.com/GitMeder)                           |    [@luca4protection](https://github.com/luca4protection)                                                                   | [@mlauberg](https://github.com/mlauberg)                                             | [@drlellinger](https://github.com/drlellinger)           |                                                        |

## 📀 Eingesetzte Technologien

* [Angular](https://angular.dev/)
  * HTML/CSS
* [MySQL](https://hub.docker.com/_/mysql)
* [Node](https://hub.docker.com/_/node)
  * [Express](https://expressjs.com/)
* [Adminer](https://hub.docker.com/_/adminer/)

## ⚙️ 1. Installation & Start

```bash
git clone https://gitlab.lrz.de/luca.ernemann/raumbuchung.git
cd raumbuchung
```

## 2. 🌍 Umgebungsvariablen anpassen

Bearbeite alle `env`-Dateien bevor du sie in der Produktion einsetzt

## 3. 💻 Container starten

```bash
docker compose up -d
```

## 4. 📋 Prüfen, ob alles läuft

```bash
docker ps
```

* Das Angular Frontend wird auf Port **80** exposed
* Der NodeJS Backend-Server läuft auf Port **3000**
* MySQL läuft auf Port **3306**
* Adminer auf  **8080**

---

## Beschreibung der einzelnen Services

### Zugriff auf die Weboberfläche

Öffne [http://localhost:80](http://localhost:80)

---

### 🌐 Datenbank-Zugriff über Adminer

1. Öffne [http://localhost:8080](http://localhost:8080)
2. Logge dich mit den Login-Daten aus db/env an

---

### 🗄️ Backup & Restore

#### Backup erstellen:

```bash
docker exec -i 13rooms-db sh -c 'mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"' > backup.sql
```

#### Backup wiederherstellen:

```bash
docker exec -i 13rooms-db sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"' < backup.sql
```

---

## 🔒 Sicherheit

* **Ändere alle Passwörter in `env`-Dateien** vor dem ersten Start.
* Der MySQL-Port (3306) sollte nur lokal erreichbar sein.
* Für Produktion: SSL-Verbindungen aktivieren oder über VPN absichern.

---

## 🧰 Nützliche Docker-Kommandos

Images neu bauen:

```bash
docker compose build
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
