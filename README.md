# College Complaint Management System

A comprehensive Spring Boot application for managing student complaints in a college environment. This system demonstrates proper MVC architecture, Dependency Injection, and modern web development practices.

## 🎯 Features

- **Submit Complaints**: Students can submit complaints with categories like Wi-Fi issues, maintenance, mess feedback, etc.
- **View All Complaints**: Display all submitted complaints with filtering and search capabilities
- **Status Management**: Track complaint status (Pending, In Progress, Resolved)
- **Statistics Dashboard**: Visual analytics with charts and reports
- **Responsive Design**: Modern UI with Bootstrap styling
- **Search & Filter**: Search complaints by department, category, or student name

## 🏗️ Architecture

This application follows the **Model-View-Controller (MVC)** architecture with proper separation of concerns:

- **Model Layer**: `Complaint` entity with JPA annotations
- **View Layer**: JSP pages with Bootstrap styling
- **Controller Layer**: `ComplaintController` handling HTTP requests
- **Service Layer**: `ComplaintService` containing business logic
- **Repository Layer**: `ComplaintRepository` using Spring Data JPA

## 🔧 Technology Stack

- **Backend**: Spring Boot 3.2.0, Spring MVC
- **Storage**: In-memory store (no external database required for assignment)
- **Frontend**: JSP, Bootstrap 5, Chart.js
- **Build Tool**: Maven
- **Java Version**: 17

## 📋 Prerequisites

Before running this application, ensure you have:

1. **Java 17** or higher installed
2. **Maven 3.6+** installed

## 🚀 Setup Instructions

### 1. Storage Setup (Assignment Mode)

No database needed. The app uses an in-memory store (`InMemoryComplaintStore`) to keep complaints for the running session. Data resets on restart.

### 2. Application Configuration

`src/main/resources/application.properties` is preconfigured for JSP view resolution and logging only.

### 3. Build and Run

1. **Clone or download** the project files
2. **Navigate** to the project directory
3. **Build** the project:
```bash
mvn clean install
```
4. **Run** the application:
```bash
mvn spring-boot:run
```

### 4. Access the Application

Once the application starts, you can access it at:
- **Home Page**: http://localhost:8080/complaints/form
- **All Complaints**: http://localhost:8080/complaints/list
- **Statistics**: http://localhost:8080/complaints/statistics

## 📁 Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── com/college/complaint/
│   │       ├── ComplaintManagementApplication.java
│   │       ├── controller/
│   │       │   └── ComplaintController.java
│   │       ├── model/
│   │       │   └── Complaint.java
│   │       ├── repository/
│   │       │   └── ComplaintRepository.java
│   │       └── service/
│   │           └── ComplaintService.java
│   ├── resources/
│   │   └── application.properties
│   └── webapp/
│       └── WEB-INF/
│           └── views/
│               ├── complaint-form.jsp
│               ├── complaint-list.jsp
│               ├── complaint-details.jsp
│               ├── complaint-edit.jsp
│               ├── complaint-statistics.jsp
│               └── my-complaints.jsp
├── pom.xml
├── database-setup.sql
└── README.md
```

## 🎨 Key Features Demonstrated

### 1. Dependency Injection
- Constructor-based injection in `ComplaintController` and `ComplaintService`
- Loose coupling between layers using `@Autowired`

### 2. MVC Architecture
- **Model**: `Complaint` class
- **View**: JSP pages with modern Bootstrap UI
- **Controller**: Request mappings for form submit, list, details, search, status update

### 3. In-Memory Persistence
- Simple `InMemoryComplaintStore` component for the assignment
- No external DB; data resets on restart

### 4. Validation
- Bean validation with `@Valid` and validation annotations
- Form validation and error handling

## 🔍 UI Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/complaints/form` | Display complaint submission form |
| POST | `/complaints/submit` | Submit a new complaint |
| GET | `/complaints/list` | Display all complaints |
| GET | `/complaints/{id}` | View complaint details |
| POST | `/complaints/{id}/status` | Update complaint status |
| POST | `/complaints/delete/{id}` | Delete a complaint (student page) |
| GET | `/complaints/search/department` | Search by department |
| GET | `/complaints/search/category` | Search by category |
| GET | `/complaints/search/name` | Search by student name |
| GET | `/complaints/statistics` | View statistics dashboard |

## 📊 Data Model

`Complaint` fields:
- `id`: Auto-generated (in-memory)
- `name`: Student name
- `studentId`: Student ID
- `department`: Department name
- `category`: Complaint category
- `description`: Detailed complaint description
- `createdAt`: Submission timestamp
- `status`: PENDING, IN_PROGRESS, RESOLVED

## 🎓 Educational Value

This project demonstrates:
- **Spring Boot** auto-configuration and starters
- **MVC** pattern implementation
- **Dependency Injection** for loose coupling
- **JSP** for view rendering
- In-memory persistence to simplify the assignment focus on MVC + DI
- **Maven** for dependency management

## 🐛 Troubleshooting

1. **Port Already in Use**:
   - Change port in `application.properties`: `server.port=8081`
2. **JSP Not Rendering**:
   - Ensure `tomcat-embed-jasper` dependency is included
   - Check JSP file paths in `application.properties`

---

**Happy Coding! 🚀**
