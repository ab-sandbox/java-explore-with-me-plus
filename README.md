## Explore With Me

Explore With Me is a backend application for discovering events, managing participation requests, and collecting event
statistics.

### Features

- Event creation, editing, publication, and moderation.
- Public event discovery with filtering, sorting, and pagination.
- Participation requests and participant limits.
- User and category management.
- Curated event compilations.
- Event comments with author management and administrative moderation.
- API hit tracking and aggregation by URI, including unique IP-based statistics.

### Architecture

The application consists of two independently deployable Spring Boot services, each backed by its own PostgreSQL
database. The main service communicates with the statistics service over HTTP through a dedicated client module.

```mermaid
flowchart LR
    Client[API Consumer] --> Main[Main Service]
    Main --> MainDB[(Main Database)]
    Main -->|HTTP / Stats Client| Stats[Statistics Service]
    Stats --> StatsDB[(Statistics Database)]
```

#### Project structure

```text
.
├── ewm-main-service/
├── ewm-stats-dto/
├── ewm-stats-service/
│   ├── ewm-stats-client/
│   └── ewm-stats-server/
├── postman/
├── ewm-main-service-spec.json
├── ewm-stats-service-spec.json
├── docker-compose.yml
└── pom.xml
```

| Module             | Responsibility                                                         |
|--------------------|------------------------------------------------------------------------|
| `ewm-main-service` | Event management, discovery, participation, compilations, and comments |
| `ewm-stats-server` | Endpoint hit storage and statistics aggregation                        |
| `ewm-stats-client` | HTTP integration with the statistics service                           |
| `ewm-stats-dto`    | Shared statistics API contracts                                        |

### Technology stack

- Java 21, Spring Boot 3.3, Spring MVC
- Spring Data JPA, Hibernate, PostgreSQL 16, Flyway
- Maven, Docker, Docker Compose
- JUnit 5, Mockito, Testcontainers, Postman
- Checkstyle, SpotBugs, JaCoCo
- Spring Boot Actuator, OpenAPI, GitHub Actions

### Getting started

#### Prerequisites

- JDK 21
- Maven
- Docker with Docker Compose

#### Build and run

```bash
git clone https://github.com/ab-sandbox/java-explore-with-me-plus.git
cd java-explore-with-me-plus

mvn clean package -DskipTests
docker compose up -d --build
docker compose ps
```

| Service             | Local address           |
|---------------------|-------------------------|
| Main API            | `http://localhost:8080` |
| Statistics API      | `http://localhost:9090` |
| Main database       | `localhost:6542`        |
| Statistics database | `localhost:6541`        |

Check application health:

```bash
curl http://localhost:8080/actuator/health
curl http://localhost:9090/actuator/health
```

Stop the application:

```bash
docker compose down
```

### API overview

The main API separates public, user-scoped, and administrative operations.

| API            | Base paths                                                                                     |
|----------------|------------------------------------------------------------------------------------------------|
| Public         | `/events`, `/categories`, `/compilations`                                                      |
| User-scoped    | `/users/{userId}/events`, `/users/{userId}/requests`, `/users/{userId}/comments`               |
| Administrative | `/admin/users`, `/admin/events`, `/admin/categories`, `/admin/compilations`, `/admin/comments` |
| Statistics     | `POST /hit`, `GET /stats`                                                                      |

#### Discover events

```bash
curl -G http://localhost:8080/events \
  --data-urlencode "sort=EVENT_DATE" \
  --data-urlencode "from=0" \
  --data-urlencode "size=10"
```

#### Retrieve event comments

```bash
curl http://localhost:8080/events/1/comments
```

The example assumes an existing event with ID `1`.

#### API contracts

- [Main service OpenAPI specification](ewm-main-service-spec.json)
- [Statistics service OpenAPI specification](ewm-stats-service-spec.json)
- [Comments API Postman collection](postman/feature.json)

### Testing and code quality

Run automated tests (Docker must be available for Testcontainers):

```bash
mvn clean test
```

Run the configured static analysis and coverage profiles:

```bash
mvn clean verify -Pcheck,coverage
```

The repository includes unit tests, database integration tests, and a Postman collection for the comments API. The
existing pull request workflow delegates API testing to the original Yandex Practicum reusable workflow.

### Project background

Originally developed as a collaborative graduation project for the Yandex Practicum Java development program.

[Original team repository](https://github.com/ann-kefri/java-explore-with-me-plus)
