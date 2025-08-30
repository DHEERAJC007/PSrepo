# Recipe Search API

This is a Spring Boot application that provides a RESTful API for searching recipes.

## Features

-   Exposes REST endpoints to search for recipes.
-   Uses an in-memory H2 database to store recipe data.
-   Implements free-text search using Hibernate Search.
-   Provides API documentation using Swagger/OpenAPI.

## Prerequisites (Portable Java Setup)

Since you cannot install software that requires admin privileges, you can run this application using a **portable JDK**. This does not require installation.

1.  **Download Portable JDK**:
    -   Go to the [Adoptium Temurin 17 LTS Archive](https://adoptium.net/temurin/releases/?version=17).
    -   **Alternative (Oracle)**: If the above link is blocked, you can download from the [Oracle Java 17 Archive](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html).
    -   On either site, find the **Windows x64** version and download the **Compressed Archive (.zip)** file. Do NOT download the installer (.msi or .exe).

2.  **Extract the JDK**:
    -   Inside the `recipe-search-api` project folder, create a new folder named `jdk-17`.
    -   Extract the contents of the downloaded zip file directly into this new `jdk-17` folder.
    -   After extraction, your project structure should look like this:
        ```
        recipe-search-api/
        ├── jdk-17/
        │   ├── bin/
        │   ├── conf/
        │   ├── ... (other jdk files)
        ├── .mvn/
        ├── src/
        ├── mvnw.cmd
        └── pom.xml
        ```

3.  **CRITICAL - Verify the Folder Structure**:
    -   After extracting, open the `jdk-17` folder.
    -   You should **immediately** see folders like `bin`, `conf`, and `lib`.
    -   **If you see another folder inside `jdk-17` (e.g., `jdk-17.0.10_7`), the structure is wrong.** You must move all the contents from that subfolder directly into the `jdk-17` folder.

    -   **Correct:** `recipe-search-api\jdk-17\bin`
    -   **Incorrect:** `recipe-search-api\jdk-17\jdk-17.0.10_7\bin`

## Build

With the portable JDK in place, navigate to the `recipe-search-api` directory and run the following command:

```bash
./mvnw.cmd clean install
```

## Run

To run the application, use the following command:

```bash
./mvnw.cmd spring-boot:run
```

The application will be available at `http://localhost:8080`.

## Final Manual Setup (If All Else Fails)

This error means your network is **still corrupting the file even during a manual download**. This is the last resort to fix this.

1.  **Delete the corrupted file**:
    -   Go to the `recipe-search-api\.mvn\wrapper` directory.
    -   Delete the existing `maven-wrapper.jar` file.

2.  **Download Manually**:
    -   Open your web browser.
    -   Go to this direct URL: `https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar`
    -   Your browser will download the file.

3.  **VERIFY THE DOWNLOAD**:
    -   Go to your `Downloads` folder.
    -   Right-click the `maven-wrapper-3.2.0.jar` file and check its properties.
    -   The file size **must be approximately 62 KB**. If it is only a few KB, the download was corrupted. You must find a way to download this file cleanly (e.g., using a different network or computer and transferring it via USB). **The build will not work until you have a clean ~62 KB file.**

4.  **Move and Rename the File**:
    -   Once you have a verified, ~62 KB file, move it into the `recipe-search-api\.mvn\wrapper` directory.
    -   **Important**: Rename the file from `maven-wrapper-3.2.0.jar` to exactly `maven-wrapper.jar`.

5.  **Run the Build**:
    -   Go back to the `recipe-search-api` directory in your terminal.
    -   Run `./mvnw.cmd clean install`.

This is the definitive way to solve the issue. The build cannot succeed without a valid `maven-wrapper.jar` file.

## API Documentation

The API documentation is available at `http://localhost:8080/swagger-ui.html`.

### Endpoints

-   `POST /api/recipes/load`: Loads the recipe data into the in-memory database. (Note: Currently a placeholder due to network restrictions).
-   `GET /api/recipes/search?query={text}`: Searches for recipes by name and cuisine.
-   `GET /api/recipes/{id}`: Retrieves a specific recipe by its ID.