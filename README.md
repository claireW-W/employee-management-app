# Employee Management System

## 🧩 Project Overview

A full-stack web application for managing employee information with CRUD operations. This project demonstrates the integration of Angular frontend with .NET backend API, containerized with Docker for easy deployment and scalability.

## ⚙️ Tech Stack

**Frontend:**
- Angular 18
- Bootstrap 5
- RxJS
- TypeScript

**Backend:**
- .NET 9.0
- ASP.NET Core Web API
- Entity Framework Core
- Swagger/OpenAPI

**Database:**
- Entity Framework InMemory Database

**DevOps:**
- Docker & Docker Compose
- Nginx

## 🔍 Key Features

- **View employee list** - Display all employees in a responsive table with pagination support
- **Create new employees** - Add employees with validation for required fields (name, email, phone, position)
- **Edit existing employees** - Update employee information through a form-based interface
- **Delete employees** - Remove employees from the system with confirmation
- **RESTful API** - Complete REST API with Swagger documentation for API testing

## 🧠 What I Learned

- Learned to implement a full-stack application architecture with clear separation between frontend and backend
- Gained experience with Angular standalone components and reactive forms
- Understood how to configure CORS policies for cross-origin requests between frontend and backend
- Practiced containerization with Docker multi-stage builds for optimized image sizes
- Learned to use Docker Compose for orchestrating multiple services with proper networking

## 🎥 Demo

_Coming soon_

## 🧪 How to Run Locally

### Using Docker (Recommended)

**Prerequisites:** Docker and Docker Compose must be installed.

```bash
docker-compose up --build
```

Or using the newer Docker Compose V2 command:
```bash
docker compose up --build
```

Access the application:
- **Frontend**: http://localhost:4200
- **Backend API**: http://localhost:5024
- **Swagger UI**: http://localhost:5024

To stop the services:
```bash
docker-compose down
```

### Development Mode (Without Docker)

**Prerequisites:** 
- .NET 9.0 SDK
- Node.js 20+ and npm

**Backend:**
```bash
cd backend
dotnet restore
dotnet run
```

The backend will start on http://localhost:5024

**Frontend:**
```bash
npm install
npm start
```

The frontend will start on http://localhost:4200 and automatically reload when you make changes.

**Alternative - Use the test script:**
```bash
./scripts/test-local.sh
```

This script will start both backend and frontend automatically.

## 📄 Documentation

_Coming soon_
