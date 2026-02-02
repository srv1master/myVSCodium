# myVSCodium

Ein vollständig vorkonfiguriertes VSCodium-Setup in einem Docker-Container mit Desktop-Umgebung (Openbox) und noVNC-Web-Zugriff.

## Features

- **VSCodium**: Die Open-Source-Alternative zu VS Code ohne Telemetrie.
- **Web-Zugriff**: Integrierter noVNC-Server ermöglicht den Zugriff über jeden modernen Webbrowser.
- **Desktop-Management**: Openbox & Devilspie2 sorgen für automatisches Maximieren und Fullscreen-Modus.
- **Anpassbar**: Auflösung und Skalierung über `.env` konfigurierbar.
- **Persistent**: Arbeitsbereich und Konfigurationen werden lokal gespeichert.

## Schnellstart

### Voraussetzungen

- Docker & Docker Compose installiert.

### Installation & Start

1. Klone dieses Repository:
   ```bash
   git clone <repository-url>
   cd myVSCodium
   ```

2. Passe die Einstellungen in der `.env` Datei an (optional):
   ```env
   RESOLUTION=1920x1080x24
   UI_SCALE=1.0
   ```

3. Starte den Container:
   ```bash
   docker-compose up -d
   ```

4. Öffne deinen Browser und gehe zu:
   `http://localhost:8082`

## Konfiguration

Die Konfiguration erfolgt hauptsächlich über die `.env` Datei:

- `VNC_PORT`: Der Port für den Web-Zugriff (Standard: 8082).
- `SSH_PORT`: Der Port für SSH-Zugriff (Standard: 2226).
- `RESOLUTION`: Die gewünschte Bildschirmauflösung.
- `UI_SCALE`: Skalierungsfaktor für die Benutzeroberfläche.

## Verzeichnisstruktur

- `/config`: Enthält die VSCodium-Einstellungen und Openbox-Konfiguration.
- `/workspace`: Dein Standard-Arbeitsverzeichnis für Code-Projekte.
- `/extensions`: Hier werden installierte VSCodium-Erweiterungen gespeichert.
- `/devilspie2`: Skripte zur Fenstersteuerung.

## Sicherheit

Das Standardpasswort für den Root-User ist in der `.env` (oder im Dockerfile) definiert. Es wird empfohlen, dies für produktive Umgebungen zu ändern.
