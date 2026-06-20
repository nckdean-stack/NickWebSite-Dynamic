# NickWebSite-Dynamic — Java + MySQL starter

This branch adds a minimal Spring Boot application that uses MySQL as the backend database. It includes:

- Spring Boot web + Thymeleaf
- Spring Data JPA with a simple User entity
- Dockerfile + docker-compose to run MySQL and the app locally
- application.properties configured to accept environment variables

Quick start (Docker)

1. Build and start the stack with Docker Compose:

   docker compose up --build

   - This starts a MySQL 8.0 container (database: nickdb, user: nickuser, password: nickpass).
   - The app will be available on http://localhost:8080/ after it finishes building.

2. To stop and remove containers:

   docker compose down

Quick start (local MySQL)

1. Create a MySQL database named `nickdb` and a user, or update `src/main/resources/application.properties` credentials.

   Example SQL:

   ```sql
   CREATE DATABASE nickdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   CREATE USER 'nickuser'@'localhost' IDENTIFIED BY 'nickpass';
   GRANT ALL PRIVILEGES ON nickdb.* TO 'nickuser'@'localhost';
   ```

2. Build and run locally:

   ```bash
   mvn clean package
   mvn spring-boot:run
   ```

3. Open http://localhost:8080/ to see the users list (empty initially).

Next steps

- Add REST endpoints for create/update/delete users.
- Add authentication (Spring Security).
