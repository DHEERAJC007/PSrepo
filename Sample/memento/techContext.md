# Technical Context: Recipe Search Application

## 1. Backend Technology Stack

-   **Framework**: Spring Boot 3.x
-   **Language**: Java 17
-   **Database**: H2 (In-Memory)
-   **Data Access**: Spring Data JPA / Hibernate
-   **Search**: Hibernate Search with Lucene backend for free-text search capabilities.
-   **API Documentation**: Springdoc OpenAPI (Swagger UI)
-   **Build Tool**: Maven
-   **Testing**: JUnit 5, Mockito

## 2. Frontend Technology Stack

-   **Framework**: React.js
-   **Language**: TypeScript
-   **Styling**: Styled-components or a similar CSS-in-JS library to support atomic and responsive design.
-   **State Management**: React Context or a lightweight state management library.
-   **API Client**: Axios or Fetch API for making HTTP requests to the backend.
-   **Build Tool**: Vite or Create React App
-   **Testing**: Jest, React Testing Library

## 3. System Architecture

The application will follow a classic client-server architecture:

-   **Client (Frontend)**: A single-page application (SPA) running in the user's browser. It will be responsible for rendering the UI and interacting with the backend API.
-   **Server (Backend)**: A Spring Boot application that serves the REST API. It handles business logic, data persistence, and communication with the external recipe data source.

### Data Flow
1.  **Initial Load**: The backend service will fetch data from `https://dummyjson.com/recipes`. A `RestTemplate` or `WebClient` will be used for this, wrapped in a resilient mechanism (e.g., using Resilience4j for retries/circuit breakers).
2.  **Persistence**: The fetched data will be mapped to JPA entities and stored in the H2 in-memory database.
3.  **Search**: The frontend will send search queries to a backend REST endpoint. Hibernate Search will query the H2 database.
4.  **Client-Side Operations**: The frontend will handle sorting and filtering of the received data to minimize backend calls.

## 4. Key Technical Decisions & Patterns

-   **Backend Modularity**: The backend will be structured in layers (Controller, Service, Repository, Model) to ensure separation of concerns.
-   **Externalized Configuration**: Application properties (e.g., the external API URL) will be stored in `application.properties` or `application.yml`.
-   **Exception Handling**: A global exception handler (`@ControllerAdvice`) will be used to provide consistent error responses.
-   **Frontend Atomic Design**: The UI will be built using a component-based architecture, organized according to atomic design principles (atoms, molecules, organisms).
-   **Responsive Design**: The frontend will use media queries and flexible layouts to ensure it works across various screen sizes.
-   **Lazy Loading**: For the frontend, route-based code splitting will be implemented to lazy load components for different pages if the application were to expand.