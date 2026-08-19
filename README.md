# 🚀 TalentPulse — Enterprise Employee Management System (EMS)

TalentPulse is a modern, high-performance, full-stack **Employee Management System** built with **Spring Boot 3 (Java)** on the backend, **React 18 & Tailwind CSS** on the frontend, and containerized/configured for **Linux / Ubuntu / Nginx** production deployments with **MySQL / PostgreSQL / H2** databases.

---

## 🏛️ System Architecture

```mermaid
graph LR
    subgraph Client ["Client Browser"]
        ReactUI["React + Tailwind UI (Vite)"]
    end

    subgraph WebServer ["Nginx Reverse Proxy (Port 80)"]
        StaticRoute["/ -> Static React Files"]
        APIRoute["/api/* -> Spring Boot Proxy"]
    end

    subgraph BackendApp ["Java Spring Boot Application (Port 8080)"]
        Controller["REST API Controllers"]
        Service["Service Layer & Stats Aggregator"]
        JPA["Spring Data JPA"]
    end

    subgraph DB ["Database"]
        H2["H2 (Local In-Memory)"]
        MySQL["MySQL 8.0 (Production)"]
        PostgreSQL["PostgreSQL 16 (Alternative)"]
    end

    ReactUI --> StaticRoute
    ReactUI -->|API Requests| APIRoute
    APIRoute --> Controller
    Controller --> Service
    Service --> JPA
    JPA --> H2
    JPA --> MySQL
    JPA --> PostgreSQL
```

---

## 🌟 Key Features

- **Workforce Analytics & KPI Dashboard**:
  - Live metric cards: Total workforce, active vs inactive count, average annual compensation, total payroll.
  - Interactive visual breakdown by Department with one-click filtering.
- **Full CRUD Capabilities**:
  - **Create**: Add employees with first/last name, email, phone, department, position, salary, hire date, status, and profile avatar.
  - **Read**: Dynamic table view and responsive card grid view with instant search across all fields.
  - **Update**: Modal form prefilled with existing employee details and live validation.
  - **Delete**: Protected deletion with confirmation modal.
  - **View Details**: Full-screen modal profile summary.
- **Export & Filtering**:
  - Export directory to **CSV** and formatted **JSON** with one click.
  - Filter by Department (Engineering, Product, Sales, HR, Finance, Operations) and Status (Active, On Leave, Inactive).
  - Multi-attribute sorting (Name A-Z/Z-A, Salary High/Low, Hire Date Newest/Oldest).
- **Theme & Aesthetics**:
  - Dark Mode and Light Mode support with persistent state.
  - Glassmorphic accents, micro-animations, and responsive layout.

---

## 📁 Repository Structure

```
ManageEmployeeDesign/
├── backend/                         # Spring Boot 3 Java REST API
│   ├── pom.xml                      # Maven dependencies
│   ├── Dockerfile                   # Multi-stage backend container
│   ├── .mvn/wrapper/                # Maven wrapper config
│   └── src/
│       └── main/
│           ├── java/com/ems/
│           │   ├── EmsApplication.java
│           │   ├── controller/EmployeeController.java
│           │   ├── service/EmployeeService.java
│           │   ├── repository/EmployeeRepository.java
│           │   ├── model/Employee.java
│           │   ├── dto/EmployeeStatsDTO.java
│           │   ├── config/DataInitializer.java & CorsConfig.java
│           │   └── exception/GlobalExceptionHandler.java
│           └── resources/
│               ├── application.properties          # Default H2 profile
│               ├── application-mysql.properties    # MySQL profile
│               └── application-postgres.properties # Postgres profile
│
├── frontend/                        # React 18 + Tailwind CSS App
│   ├── package.json                 # Node dependencies
│   ├── vite.config.js               # Vite configuration with API proxy
│   ├── tailwind.config.js           # Tailwind design tokens
│   ├── Dockerfile                   # Multi-stage frontend container
│   ├── nginx.conf                   # Container Nginx config
│   └── src/
│       ├── components/              # Table, Grid, Modals, Stats, Charts
│       ├── services/api.js          # API client & local cache
│       ├── App.jsx                  # Main application
│       └── index.css                # Base Tailwind styling
│
├── deploy/                          # Production Deployment Configurations
│   ├── nginx/ems.conf               # Standalone Ubuntu Nginx site config
│   ├── ems-backend.service          # Systemd service unit definition
│   └── ubuntu-setup.sh              # 1-Click Ubuntu deployment script
│
├── docker-compose.yml               # Multi-container orchestration (Full Stack)
└── README.md                        # Documentation & setup guides
```

---

## ⚡ Quick Start: Running Locally

### Prerequisites
- **Java 17+** (Java 26 or Eclipse Temurin)
- **Node.js 18+** & **npm**

---

### Step 1: Run the React Frontend

Open a terminal in the `frontend` folder:
```powershell
cd frontend
npm install
npm run dev
```
The frontend UI will be running at **`http://localhost:5173`**.

---

### Step 2: Run the Spring Boot Backend

Open a terminal in the `backend` folder:

#### With Maven (or Maven Wrapper):
```powershell
cd backend
mvn spring-boot:run
```

The Spring Boot backend will start on **`http://localhost:8080`**.
- H2 In-Memory Console: `http://localhost:8080/h2-console`
- REST API Root: `http://localhost:8080/api/employees`

---

## 🐳 Docker Deployment (1-Command)

To spin up the entire stack (MySQL 8 + Spring Boot + React + Nginx) with Docker Compose:

```bash
docker-compose up --build -d
```

- Web Application: `http://localhost`
- Backend API: `http://localhost:8080/api/employees`
- MySQL Database: `localhost:3306` (`user: root`, `password: rootpassword`, `database: emsdb`)

---

## 🌐 Ubuntu / Linux VPS Production Deployment (Nginx + Systemd)

To deploy on a fresh **Ubuntu 20.04 / 22.04 / 24.04 LTS** server:

1. Clone or copy this repository to the server:
   ```bash
   git clone <repo-url> /var/www/ems
   cd /var/www/ems/deploy
   ```

2. Make the script executable and run:
   ```bash
   chmod +x ubuntu-setup.sh
   ./ubuntu-setup.sh
   ```

The script automatically:
- Installs OpenJDK 17, Maven, Node.js 20, Nginx, MySQL, and UFW firewall.
- Creates and configures the `emsdb` database and credentials.
- Compiles the Spring Boot backend JAR and React production bundle (`dist/`).
- Registers and enables the `ems-backend.service` systemd service daemon.
- Configures Nginx reverse proxy routing port 80 to frontend static assets and `/api/` to backend.

---

## 📡 REST API Reference

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/api/employees` | List all employees (supports `?search=`, `?department=`, `?status=`) |
| `GET` | `/api/employees/{id}` | Get employee details by ID |
| `POST` | `/api/employees` | Create a new employee record |
| `PUT` | `/api/employees/{id}` | Update existing employee record |
| `DELETE` | `/api/employees/{id}` | Remove employee record |
| `GET` | `/api/employees/stats` | Workforce statistics, KPI counts & distributions |
| `GET` | `/api/employees/departments` | Distinct list of organization departments |

---

## 🔒 License
MIT License. Free for commercial and educational use.
