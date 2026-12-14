# FamilyCare360 Server

A generic REST backend in **Java 21 and Spring Boot 3** that serves three Android mini-apps for families: **KinderKit**, **Babysitter** and **KidApp**. Each mini-app stores its own data as generic objects on one shared server, so new apps can be added without changing the backend.

Built as a team project in the Integrative Software Engineering course at Afeka.

## What it does

- **Users and roles**: register and log in users with three roles: `ADMIN`, `SUPERAPP_USER` and `MINIAPP_USER`. Every endpoint checks the caller's role.
- **Generic objects**: create, update and read objects of any type, with paging.
- **Search**: find objects by type, by alias, by alias pattern, or by **distance from a location** (PostgreSQL with PostGIS).
- **Mini-app commands**: each mini-app sends commands to the server, which runs them and stores a history per app.
- **Admin tools**: list and clear users, objects and command history.

## Tech stack

Java 21 · Spring Boot 3.3 (Web, Data JPA) · Hibernate · PostgreSQL + PostGIS · H2 for development · JUnit 5 · SpringDoc OpenAPI (Swagger UI) · Docker Compose

## Architecture

```
boundaries/        Request and response DTOs
controllers/       REST endpoints (/superapp/users, /objects, /miniapp, /admin)
logics/            Business-logic interfaces and their implementations
converters/        Entity <-> boundary mapping
crud/              Spring Data repositories
entities/          JPA entities
```

Controllers stay thin. All rules (validation, permissions, paging) live in the logic layer, and custom exceptions map to `400`, `403` and `404` responses.

## Run it

Requirements: Docker (and Java 21 to run without Docker).

```bash
docker compose up --build
```

This builds the server, then starts PostgreSQL with PostGIS and the server. The database user and password default to local development values; set `POSTGRES_USER` and `POSTGRES_PASSWORD` to change them. The API is on http://localhost/ and Swagger UI is at http://localhost/swagger-ui.html.

To run the server alone against a local PostgreSQL:

```bash
export DB_USERNAME=... DB_PASSWORD=...
./gradlew bootRun        # port 8084
```

## API overview

| Area | Endpoints |
| --- | --- |
| Users | `POST /superapp/users`, `GET /superapp/users/login/{superapp}/{email}`, `PUT /superapp/users/{superapp}/{email}` |
| Objects | `POST /superapp/objects`, `GET /superapp/objects`, `GET /superapp/objects/{superapp}/{id}`, `PUT /superapp/objects/{superapp}/{id}` |
| Search | `GET /superapp/objects/search/byType/{type}`, `/byAlias/{alias}`, `/byAliasPattern/{pattern}`, `/byLocation/{lat}/{lng}/{distance}` |
| Mini-app commands | `POST /superapp/miniapp/{miniAppName}` |
| Admin | `GET` and `DELETE` on `/superapp/admin/users`, `/admin/miniapp`, `DELETE /superapp/admin/objects` |

## Tests

```bash
./gradlew test
```

76 JUnit tests cover users, objects, commands, admin actions and role permissions.

## Related repositories

- [KinderKit-MiniApp](https://github.com/NoaGilboa/KinderKit-MiniApp)
- [Babysitter-MiniApp](https://github.com/NoaGilboa/Babysitter-MiniApp)
- [kidApp-MiniApp](https://github.com/NoaGilboa/kidApp-MiniApp)
