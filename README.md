# Readers' Market Online Bookstore

Readers' Market is a B/S online bookstore lab project built with Java Servlet, JSP, JSTL, and JDBC. The project is managed with Maven and runs through an embedded Tomcat server. On startup, the application initializes the database tables and sample data by executing `schema.sql`.

## Features

- Home page with bookstore information and featured books
- User registration, login, and logout
- Book catalog browsing and category filtering
- Shopping cart operations, including adding books, updating quantities, deleting items, and calculating totals
- Admin book management, including adding, editing, and deleting books
- Book cover upload and static resource display
- Automatic database table creation and sample data initialization when the application starts

## Technology Stack

- Java 17
- Maven
- Jakarta Servlet 6
- JSP / JSTL / EL
- JDBC
- MySQL
- Embedded Tomcat 10.1
- HTML / CSS / JavaScript

## Project Structure

```text
.
|-- pom.xml                         # Maven project configuration
|-- start-bookstore.bat             # One-click Windows startup script
|-- start-bookstore.ps1             # PowerShell startup script
|-- docs/                           # Lab documents
|-- src/main/java/com/bookstore/
|   |-- config/                     # Application initialization and embedded Tomcat
|   |-- dao/                        # JDBC data access layer
|   |-- model/                      # JavaBean entity models
|   |-- servlet/                    # Request controllers
|   `-- util/                       # Database, view, cart, and other utility classes
|-- src/main/resources/
|   |-- db.properties               # Database connection configuration
|   |-- schema.sql                  # Table creation and initial data script
|   `-- reset-schema.sql            # Database reset script
`-- src/main/webapp/
    |-- assets/                     # Frontend resources such as CSS
    |-- uploads/                    # Uploaded book cover images
    `-- WEB-INF/views/              # JSP pages
```

## Environment Requirements

Before running the project, make sure the following software is installed:

- JDK 17 or later
- Maven 3.8 or later
- MySQL service, with the project database already created

The database connection configuration is located at:

```text
src/main/resources/db.properties
```

Update the following fields according to your MySQL environment:

```properties
jdbc.url=jdbc:mysql://host:port/bookstore?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true
jdbc.username=your_username
jdbc.password=your_password
jdbc.driverClassName=com.mysql.cj.jdbc.Driver
```

## Quick Start

### Option 1: Use the Startup Script

On Windows, double-click or run:

```powershell
.\start-bookstore.bat
```

The script checks the MySQL connection, builds the project, stops any old process, and starts the embedded Tomcat server. After startup succeeds, visit:

```text
http://localhost:8080/catalog
```

If the first run reports that `target\classpath.txt` is missing, run this command once:

```powershell
mvn dependency:build-classpath -Dmdep.outputFile=target/classpath.txt
```

### Option 2: Start Manually

First compile the project and generate the dependency classpath:

```powershell
mvn package -DskipTests
mvn dependency:build-classpath -Dmdep.outputFile=target/classpath.txt
```

Then start the embedded Tomcat server:

```powershell
java -Dserver.port=8080 -cp "target/classes;$(Get-Content target/classpath.txt)" com.bookstore.config.EmbeddedServer
```

Available pages:

```text
http://localhost:8080/home
http://localhost:8080/catalog
http://localhost:8080/cart
http://localhost:8080/login
```

## Default Accounts

The database initialization script creates the following sample accounts:

| Role | Username | Password |
| --- | --- | --- |
| Administrator | `admin` | `admin123` |
| Regular user | `reader` | `reader123` |

After an administrator logs in, the application redirects to the book management page:

```text
http://localhost:8080/admin/books
```

## Database Notes

The project contains three core tables:

- `users`: stores account usernames, passwords, display names, and roles
- `categories`: stores book category information
- `books`: stores book titles, authors, prices, stock, covers, descriptions, and category associations

When the application starts, `AppInitializer` calls `DatabaseInitializer`, which reads `src/main/resources/schema.sql` and executes it automatically.

## Build Output

After running a Maven build, the main output files are located in:

```text
target/classes/
target/online-bookstore.war
target/online-bookstore/
```

Startup logs are written to:

```text
target/server-8080.out.log
target/server-8080.err.log
```

## Notes

- `db.properties` contains database connection information. Do not commit real production usernames or passwords.
- If port `8080` is already in use, change `$port` in `start-bookstore.ps1`, or adjust `-Dserver.port` when starting manually.
- When running the project in a new environment for the first time, make sure the `bookstore` database exists in MySQL. The table structure and sample data are created automatically by the project.
