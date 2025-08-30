# Project Brief: Recipe Search Application

## Overview

This project involves the development of a full-stack recipe search application. The solution will consist of two main components:

1.  **Backend Orchestration API**: A Spring Boot-based RESTful service responsible for fetching recipe data from an external source, loading it into an in-memory H2 database, and exposing endpoints for querying the data.
2.  **Frontend Web UI**: A React-based single-page application (SPA) that provides a user-friendly interface for searching, filtering, and sorting the recipe data retrieved from the backend API.

## Core Objectives

### Backend
- **Data Ingestion**: Implement a resilient and optimized mechanism to load recipe data from the `https://dummyjson.com/recipes` dataset.
- **In-Memory Storage**: Utilize an in-memory H2 database to store the recipe data for fast retrieval.
- **RESTful Endpoints**:
    - An endpoint to trigger the data loading process.
    - An endpoint for free-text search on recipe `name` and `cuisine`.
    - An endpoint to retrieve a specific recipe by its `id`.
- **Best Practices**: Adhere to clean code principles, including modular design, logging, exception handling, unit testing, and OpenAPI documentation.

### Frontend
- **Search Interface**: Develop a responsive UI with a global search bar for querying recipes.
- **Data Display**: Present search results in a dynamic, filterable, and sortable grid.
- **Client-Side Operations**: Implement client-side sorting (by cook time) and filtering (by tags) to enhance user experience without additional backend calls.
- **Best Practices**: Follow atomic design principles, implement responsive design, and ensure the application is robust and well-tested.