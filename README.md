# Event Management System

## Project Overview

The Event Management System is a web-based application developed to simplify the process of creating, managing, and booking events. It provides a platform where administrators can manage events and users can browse available events and register for their preferred events.

The application helps reduce manual work by organizing event details, user registrations, and booking information in one place.

## Objectives

- To simplify event creation and management.
- To allow users to view and book available events online.
- To maintain user and event details efficiently.
- To provide a convenient platform for managing event bookings.

## Features

- **User Registration and Login:** Users can create accounts and securely log in using OTP verification.
- **Event Management:** Administrators can create, update, and delete events.
- **Event Booking:** Users can browse available events and register for their preferred events.
- **Booking Notifications:** Users receive notifications related to their bookings.
- **User Profile Management:** Users can manage their personal details and profile images.
- **Payment Integration:** Supports event booking payment functionality with QR code generation.
- **Feedback Management:** Users can share feedback about events.
- **Role-Based Access:** Separate access and functionalities for Admin and User.

## Modules

### 1. Admin Module
- Manage event details.
- Create and delete events.
- View and manage event bookings.
- Manage event information.

### 2. User Module
- Register and log in to the application.
- Browse available events.
- Book events.
- View booking details and notifications.
- Manage profile information.
- Submit feedback.

## Technologies Used

| Category | Technologies |
|---|---|
| Programming Language | Java |
| Frontend | HTML, CSS, JavaScript |
| Backend | JSP, Servlets |
| Database | MySQL |
| Database Connectivity | JDBC |
| Database Tool | MySQL Workbench |
| Development Environment | Eclipse Oxygen |

## Project Architecture

The application follows a client-server architecture.

- **Frontend:** Provides the user interface for interacting with the application.
- **Backend:** Java Servlets handle application logic and user requests.
- **Database:** MySQL stores user details, event information, and booking records.
- **Connectivity:** JDBC connects the Java application with the MySQL database.

## Database

MySQL is used to store and manage application data, including:

- User details
- Admin details
- Event information
- Booking records
- Payment information
- Feedback details

## Security Features

- Password encryption.
- Session management.
- Role-Based Access Control (RBAC).
- OTP-based login verification.

## Installation and Setup

1. Clone the repository:

   ```bash
   git clone <your-github-repository-url>
   ```

2. Import the project into Eclipse IDE.

3. Install and configure Apache Tomcat Server.

4. Install MySQL and open MySQL Workbench.

5. Create the required database.

6. Import or execute the database SQL scripts.

7. Configure the database connection details in the project.

8. Add the required MySQL JDBC driver.

9. Run the project on the Apache Tomcat Server.

10. Open the application in your browser.

## Project Outcome

The Event Management System provides an organized platform for managing events and handling user bookings. It reduces manual effort and makes event registration and administration easier through a centralized web application.

## My Contribution

Worked as the **Team Leader** and contributed to application development, database connectivity, module coordination, and problem-solving. Coordinated tasks among team members and worked on resolving database-related issues with guidance from the trainer.

## Future Enhancements

- Integration with online payment gateways.
- Email and SMS notifications.
- Event analytics and reporting.
- Mobile-friendly user interface.

---

**Project Type:** Academic Project  
**Domain:** Java Full Stack Development
