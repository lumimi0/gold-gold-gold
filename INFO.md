# CS:GO Case Simulator - GOLD GOLD GOLD

###### Ein Projekt von Noam Schmidiger und Luca Minotti

---

## Projektbeschrieb
Dieses Projekt ist ein simpler Case Simulator für CS:GO, bei welchem man zwischen drei verschiedenen Cases wählen und Skins mit unterschiedlichen Seltenheitsgraden ziehen kann.

### Was ist das Projekt?
Unser Case Simulator ist eine Anwendung, die das Öffnen von CS:GO Cases sehr simpel simulieren soll:
- 3 verschiedene Cases stehen zur Auswahl
- Skins mit Seltenheitsgraden (Gewöhnlich, Selten, Episch, ...)
- Realistische Drop-Raten je nach Seltenheit
- Inventar-System, um gezogene Skins zu verwalten
- Wert-Tracking für gesammelte Skins

### Tech-Stack
- Backend: Spring Boot 3.x mit Java 21 + Gradle
- Frontend: Angular 19 mit TypeScript/SCSS
- Database: PostgreSQL 15
- Container: Docker & Docker Compose

---

## Start mit Docker Compose
Das Projekt lässt sich ganz leicht mit einem einzigen Befehl mithilfe von Docker starten:
```bash
docker-compose up --build
```

Anschliessend ist das Projekt auf folgenden URLs erreichbar:
- Frontend: http://localhost (Port 80)
- Backend: http://localhost:8080
- Database: localhost:5432

Das ganze lässt sich auch wieder mit einem einfachen Befehl stoppen:
```bash
docker-compose down
```

---

## Entwicklung mit Dev Container
1. VS-Code öffnen
2. "Docker" und "Dev Containers" Extensions installieren (falls noch nicht vorhanden)
3. Projekt öffnen
4. `Ctrl + Shift + P` klicken
5. "Dev Containers: Reopen in Container" anwählen
6. Warten, bis der Container gebaut ist

### Dev Container Features
- Java 17 mit Gradle Support
- Node.js 18 mit npm/Angular CLI + TypeScript
- PostgreSQL Client Tools integriert
- Code Quality Tools: ESLint, Prettier GitLens
- 30+ VS-Code Extensions automatisch installiert:
  - Java: Extension Pack, Spring Boot Dashboard, Gradle Support
  - Frontend: TypeScript, Tailwind CSS, ESLint Integration
  - Database: PostgreSQL/MySQL Client, REST Client für API-Tests
  - Git: GitLens, Git History, Live Share
  - DevOps: Docker Extension, YAML Support
- Debug Support: Java Debug Port (5005) vorkonfiguriert
- Auto-Formatting: Code wird beim Speichern automatisch formatiert

### Entwickeln im Container
Im Container lässt sich ganz einfach mit folgenden Befehlen entwickeln:
```bash
# Backend
cd backend
./gradlew bootRun

# Frontend
cd frontend
npm start
```

Anschliessend ist das Projekt auf folgenden URLs erreichbar:
- Frontend: http://localhost:4200
- Backend: http://loclahost:8080
