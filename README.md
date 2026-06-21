# Firebase Emulator Suite Docker Environment

A fully automated, zero-login Docker setup for running the Firebase Emulator Suite locally. This configuration allows you to spin up localized Firestore, Database, and Pub/Sub emulators using a single command—no Google Account authentication or tokens required.

---

## 🏗️ Project Architecture

```text
├── .env.example         # Template configuration for project names
├── .gitignore           # Version control rules
├── CHANGELOG            # Project history log
├── Dockerfile           # Builds Node.js, Firebase Tools, and OpenJDK 25
├── docker-compose.yml   # Maps ports, volumes, and execution commands
└── README.md            # You are here
```

---

## 🚀 Getting Started

### 1. Environment Configuration

Create your environment file named `.env` in the root directory:

```bash
cp .env.example .env
```

### 2. Boot the Stack

Build the underlying images and start the entire suite of emulators using a single command:

```bash
docker compose up --build
```

### 3. Open the Dashboard

Once the startup scripts finish loading inside your terminal, open your host browser and head to:
👉 **[http://localhost:4000](http://localhost:4000)**

---

## 💾 Data Persistence & The `.data` Folder

This stack is configured to retain your database records and test accounts across restarts.

* **First Time Boot Note**: On the very first run, you might see a warning stating the import directory `./.data` does not exist. This is expected. 
* **Automatic Export**: The `--export-on-exit=./.data` flag forces Firebase to skip creating randomly named backup folders. Instead, it writes directly into your static `./.data` directory upon shutdown.
* **Stateful Reloads**: On all subsequent boots, the engine will read directly from the `./.data` folder to pick up exactly where you left off.
* **Safe Shutdowns**: To ensure your database does not corrupt and saves correctly, always exit using `Ctrl + C` in the active terminal window or by executing `docker compose down` in an alternate terminal window.

---

## 🔌 Port Mappings Reference

| Target Service | Network Port | Description |
| :--- | :--- | :--- |
| **Emulator Dashboard UI** | `4000` | Administrative visual interface |
| **Authentication** | `9099` | User profiles, tokens, and signup flows |
| **Firestore Database** | `8080` | Document-based NoSQL emulator core |
| **Realtime Database** | `9000` | JSON tree database emulator engine |
| **Cloud Functions** | `5001` | Local backend function triggers & environment |
