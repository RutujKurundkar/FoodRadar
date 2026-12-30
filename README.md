# FoodRadar

Start with [FoodRadar-Guide.md](FoodRadar-Guide.md) for the updated STS setup, Google APIs, release checks, changed files and manual tests.

A Java 21 web app for finding food places, saving favourites and reading local food guides. The original Spring Boot MVC, JSP, JPA, user area and admin dashboard are the basis of this revision.

## Run the classroom demo on Windows

1. Extract the ZIP and open PowerShell in the `FoodRadar` folder.
2. Run `java -version` and check that Java 21 is selected.
3. Set an administrator email and a password you choose. Then start the bundled WAR.

   ```powershell
   $env:ADMIN_EMAIL = "admin@foodradar.test"
   $env:ADMIN_PASSWORD = Read-Host "Choose a demo admin password (8+ characters)"
   java -jar .\demo\foodradar.war --spring.profiles.active=demo
   ```

4. Open **http://localhost:8080/** after startup. Register a separate user, sign in and search for **Kharghar**, **Wakad** or **CBD Belapur**. Leave the other fields at their defaults for the first search. Use another browser profile to sign in as admin at the same time.
5. If port 8080 is occupied, add `--server.port=8081` to the command and open **http://localhost:8081/**.

The demo uses a bundled, fictional place catalog and an in-memory H2 database. The demo runs on the same computer and resets accounts, favourites, guides and history when the process restarts. Use the same browser profile and URL host throughout the presentation. You can navigate or reopen the site in the same browser profile while the app is running. The bundled server keeps the session for two hours of inactivity, and the browser cookie lasts up to eight hours from sign-in. Sign-out, an account change or a fresh browser profile requires a new login.

## Import and edit in Spring Tools Suite

Use **File → Import → Maven → Existing Maven Projects** and select the folder containing `pom.xml`. Set the project's installed JRE to a **JDK 21**. Open the run configuration for `FoodRadarApplication`, set **Program arguments** to `--spring.profiles.active=demo`, and add the two admin environment variables above. Run as **Spring Boot App**. You can also rebuild with `mvn clean package` and run `java -jar target/foodradar.war --spring.profiles.active=demo`. Maven needs to fetch dependencies on the first build.

## Use MySQL and live Google Places

1. Start MySQL and create the database. On a fresh setup, run `database/schema.sql` in MySQL Workbench or the MySQL client to also get two example food guides. An existing `foodradar_db` can be reused.
2. Set `DB_URL`, `DB_USERNAME` and `DB_PASSWORD` to your local MySQL connection. Set `GOOGLE_MAPS_API_KEY` to a server-side key for **Places API (New)** and **Geocoding API** in a project with billing enabled.
3. Set `ADMIN_EMAIL` and `ADMIN_PASSWORD` before starting if you want to create a new admin. Use a new email if it already belongs to a normal user. For an existing administrator, changing environment variables does not replace that account's password. If the old classroom admin account still exists in MySQL, sign in and change its password through **Users → Edit** before using that database beyond class.
4. Run `java -jar target/foodradar.war` (or the bundled WAR) with no demo profile. See `.env.example` for the variable names. Set them in your terminal or STS run configuration, since Spring Boot does not automatically load a plain `.env` file.

Under an external Tomcat deployment, use Jakarta-compatible Tomcat 10.1 and deploy `foodradar.war`. The usual URL is **http://localhost:8080/foodradar/**. Restart Tomcat after changing its environment settings. Use HTTPS and `SESSION_COOKIE_SECURE=true` if deploying the browser app over HTTPS. In a non-root deployment, keep the context path in your bookmarks.

## How to explain it in your viva

- **JSP form → MVC controller → service → repository → database**. The controller validates inputs. The service applies rules such as filtering and ownership. JPA repositories persist application data. The JSP renders the response.
- **Browser login** uses Spring Security form login. The browser sends the session cookie on subsequent requests, and Spring restores the signed-in user. The account version check ends the session when an admin changes or disables the account.
- **Search** uses a typed area for text search, or GPS coordinates to apply a search radius. The results are limited to the candidates returned by Google or the sample catalog, then filtered by rating, price and vegetarian availability.
- **Admin and API** have separate access rules. A normal browser login gives access only to the JSP side. The Postman collection demonstrates `POST /api/auth/login` and `Authorization: Bearer ...` for JSON food-guide endpoints. Set `baseUrl` to the app root including any Tomcat context. Set a private Base64 signing secret of at least 32 decoded bytes if API tokens need to survive application restarts. The browser session does not use that secret.
- **Database** uses four tables. See [docs/ER_DIAGRAM.md](docs/ER_DIAGRAM.md).

Suggested demo order: register → sign in → search Kharghar → open details → save a favourite → check search history → click the FoodRadar logo and continue exploring → open the admin dashboard from a separate browser profile → create a food guide → view it as the user.

### Run from STS using Google Places

For the sample restaurant catalog, add `--spring.profiles.active=demo` under **Run Configurations → Arguments → Program arguments**. Do not configure a Google key for that mode.

For actual Google results, remove the demo profile argument or leave it blank, then configure the ordinary MySQL profile and your key:
1. Open **Run → Run Configurations… → Spring Boot App → FoodRadarApplication → Environment → New…**.
2. Enter the name `GOOGLE_MAPS_API_KEY` and the key created in your Google Cloud project. Add your MySQL settings (`DB_URL`, `DB_USERNAME`, `DB_PASSWORD`) in the same Environment tab.
3. In Google Cloud, enable **Places API (New)** and **Geocoding API** and ensure billing is configured for that project. Allow both services in the API restrictions for this key. Since FoodRadar calls Places from Java on the server, choose an appropriate server-side restriction for where you run it. A browser referrer restriction does not apply to this server request.
4. Click **Apply → Run**. Restart FoodRadar each time you change the key.

Do not paste the key into source code, screenshots, or chat. A key copied into `application.properties` can be committed or shared with the entire team. If you choose to set it there locally, put it only in an ignored local file and do not include that file in the project ZIP.

The two settings `google.places.api-key` and `GOOGLE_MAPS_API_KEY` are both accepted. The second one is recommended in STS because it keeps the key out of project files. The app trims accidental leading or trailing spaces. A key starting with a placeholder such as `YOUR_` or `PASTE` is treated as missing.


### Account and location checks

Full names accept letters, spaces and combining marks. Emails must start with an ASCII letter. A case-insensitive lookup and the existing database constraint guard against duplicate registrations.

Type an area and select **Check address**, choose a suggestion, or use **Find places**. Live searches verify the address with Google. **Use My Location** resolves the device position and keeps the original GPS point for restaurant search. Manual edits clear that point. The demo profile only matches the local sample catalog. 

## Project Status & Roadmap

- **Current (`backend/`):** Spring Boot, JSP, SQL, JWT REST APIs, and Google Places integration.
- **Planned (`backend-dotnet/`):** Extending the backend services to .NET.

## Credits

Originally collaborated on in the shared team repository (`sujaltawarecmaug26/FoodRadar`). This repository maintains my standalone version and upcoming .NET extension.
