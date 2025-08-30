# Active Context: Recipe Search Application

## Current Focus
The immediate focus is on setting up the backend project structure. This includes:
1.  Initializing a new Spring Boot project with the necessary dependencies (Web, JPA, H2, Lombok, Springdoc, Hibernate Search).
2.  Defining the initial data model (JPA entities) based on the `dummyjson.com/recipes` payload.
3.  Establishing the layered architecture (Controller, Service, Repository).

## Next Steps
-   Implement the data loading service to fetch recipes from the external API.
-   Create the initial REST controller with a placeholder endpoint for data loading.
-   Configure the H2 in-memory database and Hibernate Search.

## Active Decisions & Considerations
-   The project will be bootstrapped using Spring Initializr to ensure a standard setup.
-   The initial data model will include fields relevant for searching and displaying recipes, such as `name`, `cuisine`, `cookTimeMinutes`, `tags`, and `image`. Other fields may be omitted for simplicity in the initial phase.
-   Lombok will be used to reduce boilerplate code in the data model and other classes.