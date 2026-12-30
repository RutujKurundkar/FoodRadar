# FoodRadar | Setup and testing guide

**15 December 2026** · Spring Boot 3.4.5 · JDK 21 · Maven WAR · JSP and Bootstrap · MySQL

The ZIP contains the complete Maven project and a rebuilt `demo/foodradar.war`. Open the project in Spring Tool Suite to edit it. The WAR lets you try the same build without importing any source files.

## 1. Run the updated project in STS on Windows

1. Stop your previous FoodRadar run using the red square in the STS Console. Keep the old source folder. Extract the new ZIP into a different folder.
2. If STS already has a project named FoodRadar, use **File → Switch Workspace → Other** to open a fresh workspace. This avoids a project-name conflict and leaves the original intact. Copy your existing environment settings into the new launch configuration.
3. Under **Window → Preferences → Java → Installed JREs**, select your JDK 21 installation. If needed, use **Add → Standard VM** and choose the JDK folder above `bin`. Keep your existing Lombok setup. The uploaded Maven configuration already includes Lombok.
4. Select **File → Import → Maven → Existing Maven Projects**. Choose the extracted **FoodRadar** folder containing `pom.xml`. Tick the project and click **Finish**. Wait for Maven to finish downloading dependencies.
5. Right-click the project → **Maven → Update Project** → **OK**. Select **Project → Clean** and clean FoodRadar. To run the suite inside STS, use **Run As → Maven build…** with goals `clean verify` and JDK 21.
6. For live mode, start your existing MySQL service. Keep `foodradar_db` and your current database settings. There is no schema migration. Skip the SQL initialization script on an existing database.
7. Open **Run → Run Configurations → Spring Boot App** and create or select the FoodRadar launch. Set the project to FoodRadar and the main class to `com.cdac.FoodRadarApplication`. Use the project root as the working directory. In **Environment**, add the variables below. Leave the demo profile and demo program argument off for live results.
8. Click **Apply → Run**. Alternatively, after saving the configuration, right-click `FoodRadarApplication.java` under `src/main/java → com.cdac` and select **Run As → Spring Boot App**. Use the existing launch if STS offers a choice. The app starts embedded Tomcat.
9. Wait for `Started FoodRadarApplication`. Open [localhost on port 8080](http://localhost:8080/). If your existing `PORT` differs, use that port. Sign in as a regular user for restaurant search. An administrator goes to the dashboard.
10. If you see the old UI, confirm the launch project and refresh the browser with **Ctrl + F5**. If STS marks Lombok-generated constructors or getters as missing while Maven builds successfully, check that Lombok is installed for this copy of STS and restart the IDE.

### Quick offline demo

From PowerShell in the extracted FoodRadar folder, with Java 21 selected, run the following command.

```powershell
java -jar .\demo\foodradar.war --spring.profiles.active=demo
```

Open [FoodRadar](http://localhost:8080/), register a temporary account and try **Kharghar**, **Wakad** or **CBD Belapur**. The banner identifies demo mode. H2 resets on restart. The sample catalog cannot verify real addresses, autocomplete or reverse geocode. GPS in demo mode can filter sample places by distance. For a normal live WAR launch with the variables below set, omit the demo argument.

## 2. Google and database settings

In the [Google Cloud API Library](https://console.cloud.google.com/apis/library), select your existing billing-enabled Google Cloud project. Enable both services below and include both in the API restrictions for the existing server key. Keep the key private. Use an appropriate server restriction such as the application's outbound IP where stable. A browser referrer restriction is unsuitable for this Java client.

| Service | Used for |
| --- | --- |
| Geocoding API | Address verification, multiple matches and GPS reverse geocoding through v4 |
| Places API (New) | Autocomplete, Text Search, Nearby Search and place details |

These calls run on the server. There is no additional Maps JavaScript key to put in a JSP. Google may bill requests. Check usage limits and billing before live tests.

| STS environment variable | What to enter |
| --- | --- |
| `GOOGLE_MAPS_API_KEY` | Your private key authorized for both services. Reuse your existing key if authorized. |
| `DB_URL` | Keep your existing value. The default is `jdbc:mysql://localhost:3306/foodradar_db?serverTimezone=Asia/Kolkata`. |
| `DB_USERNAME` and `DB_PASSWORD` | Use the credentials you already use with MySQL. The unchanged defaults are root and an empty password. |
| `GOOGLE_PLACES_AUTOCOMPLETE` | Optional. Defaults to `true`. Use `false` to disable suggestion requests to Google. Manual verification remains available. |
| `ADMIN_EMAIL`, `ADMIN_PASSWORD` and `ADMIN_NAME` | Keep existing settings if applicable. Bootstrap credentials are only needed to create an initial administrator. |
| `JWT_SECRET`, `JWT_EXPIRATION_MS`, `SESSION_COOKIE_SECURE` and `PORT` | Preserve your previous settings. For local HTTP, leave the secure-cookie flag at its existing default of false. |

**No hand edits are needed in application.properties.** The package keeps the existing key mapping and Places URL, and adds the following properties. Restart the application after changing environment variables. STS does not automatically apply the example environment file.

```properties
google.geocoding.base-url=https://geocode.googleapis.com
google.places.autocomplete=${GOOGLE_PLACES_AUTOCOMPLETE:true}
server.error.include-message=never
server.error.include-stacktrace=never
server.error.include-binding-errors=never
server.error.include-exception=false
```

For the Google request formats, see [address geocoding](https://developers.google.com/maps/documentation/geocoding/geocoding), [reverse geocoding](https://developers.google.com/maps/documentation/geocoding/reverse-geocoding) and [Autocomplete (New)](https://developers.google.com/maps/documentation/places/web-service/place-autocomplete).

## 3. How the changes work

### Accounts

- **Full name** accepts Unicode letters and attached vowel signs or other combining marks needed for Indian scripts. Spaces are collapsed and trimmed, and text is normalized to NFC. Digits, punctuation, emoji and blank names fail. The existing 100-character limit remains.
- **Email** uses the same format rule in registration, web login and JWT login. It starts with an ASCII letter, has one @, no spaces, no empty dot segments, valid domain labels and a final extension of 2–63 ASCII letters. It keeps the 190-character database limit. Mailbox existence and ownership are outside this format check.
- **Duplicate prevention** uses lowercase storage, case-insensitive lookup and the existing unique constraint for simultaneous submissions. The duplicate message appears under the email field. Password confirmation, the 72-byte UTF-8 limit and BCrypt remain in place.
- **Layered validation** combines HTML input attributes, live browser checks, Jakarta Bean Validation and service checks. Web login checks the email before Spring can trim spaces. Administration forms follow the same name and email rules. Previously saved rows are not rewritten. Accounts with previously accepted malformed addresses may need an administrator to correct them.
- **Feedback** uses inline messages, green and red states, accessible status announcements and focus on the first invalid account field.

### Location and search

1. Type a location. The browser rejects invalid characters and entries without a letter. Numbers in addresses remain usable. After three characters and a 400 ms pause, live mode can request suggestions. Choose a suggestion or press **Check address** to see the resolved address before searching. **Find places** also verifies a typed location.
2. The server validates the input, then requests Google geocoding with an India region preference. It ignores unusable results and responses flagged as partial matches. Similar matches appear as selectable addresses. If suggestions are unavailable, the full address can still be submitted. Actual matching and spelling corrections depend on Google.
3. **Use My Location** asks for device permission. The browser sends the coordinate pair through an authenticated, CSRF-protected POST. The server validates both coordinates and reverse geocodes the position. The restaurant search uses the original device coordinates. Use localhost or HTTPS for browser location access.
4. The search and results pages use the formatted address and any supplied place, locality, area, street, city, district, state, postal code and country fields. Unavailable fields stay hidden. **Change Location** clears the choice. Typing cancels older lookups and clears the GPS pair. Late GPS callbacks cannot replace a manual edit.
5. A server session can reuse a verified selection for five minutes if the input still matches. Each session holds at most 24 choices. Changed or expired selections trigger new validation. GPS history retains the original generic label. Manual history uses the entered location. Invalid lookups do not write search history.
6. Manual queries use the resolved address in Places Text Search. GPS keeps Nearby Search, or location-biased Text Search for a keyword, followed by the existing distance check. Rating, price and vegetarian filters remain. A valid search can return zero matches. Live failures never fall back to sample data.

| Situation | User feedback |
| --- | --- |
| Invalid name | Invalid username. Only letters and spaces are allowed. |
| Invalid email | Invalid email address. Please enter a valid email address such as suraj@gmail.com. |
| Duplicate email | This email address is already registered. Please log in instead. |
| Invalid input | Invalid location. Please enter a valid area, city or address. |
| Unresolved address | Location not found. Please check the spelling or enter a more specific location. |
| Empty restaurant result | No restaurants found in this area. Please try another location or change your filters. |
| GPS denied, unavailable or timed out | Each case has a separate message with a manual-entry option. |
| Missing credentials, provider access failure, quota or connection failure | Safe configuration, request-limit or temporary-unavailability messages. Provider diagnostics stay out of the page. |

## 4. Verification


The final Maven build ran on JDK 21 with Maven 3.9.9. **81 tests passed, 0 failed, 0 errors and 0 skipped.** The 7 existing tests passed alongside 66 validation cases and 8 location-service tests. The WAR in the ZIP was copied from this build.

| Check | Coverage |
| --- | --- |
| Registration and login | Browser and server checks, Indian scripts, whitespace cleanup, supplied examples, mixed-case login, duplicates, invalid requests and password mismatch |
| Browser | Chromium at 390 px and 1366 px widths, rendered JSPs, inline feedback, manual verification, search, address cards, filters and navigation |
| MySQL | Fresh isolated MySQL Community Server 8.4 instance with Connector/J, regular accounts, favourites, history, admin sign-in, dashboard and user and guide pages |
| Security | Direct form POSTs with invalid inputs, JavaScript-disabled forms, JWT sign-in and an authenticated guide request |
| Google adapter | Local HTTP test responses and Spring mock server tests for autocomplete, manual and reverse lookup, ambiguous places, empty results, provider errors, missing key, quota, restaurant search and details |
| GPS | Chromium position simulation, permission denied, unavailable, timeout, a late callback after typing, clearing old coordinates and a nearby request with the original point |
| Offline demo | Bundled WAR with the demo profile, temporary H2 data, sample search, details, favourites, history and admin pages |

**Still requires live verification.** No private key or live Google project was used. Google billing, quota, key restrictions, actual address matches, returned restaurants and physical-device GPS accuracy were not verified. Windows STS, your existing database, external Tomcat and browsers other than Chromium were not tested here. The browser checks were run separately from Maven. The JUnit tests ship in the project. No test provider is configured in the live application.

## 5. Manual checklist

Use a separate test account and avoid changing existing users. Check the following after launching the project.

- [ ] Type `Suraj`, `Suraj Chavan`, `Suraj Sayajirao Chavan` and `सूरज चव्हाण`. Check the green state. Type repeated spaces, leave the field and check the normalized name.
- [ ] Try `1234`, `12suraj`, `suraj123`, `sur@aj`, `@suraj`, `suraj#chavan`, an emoji, a blank value and spaces. Confirm the red border and error. Correct the text and check that the error clears immediately.
- [ ] Check both forms with `suraj@gmail.com`, `suraj123@gmail.com`, `suraj.chavan@outlook.com` and `suraj_chavan@yahoo.co.in`. Use an address you control for the account you actually create.
- [ ] Reject `123@gmailcom`, `suraj@gmailcom`, `surajgmail.com`, `suraj@@gmail.com`, `suraj@gmail.`, `suraj@.com`, `suraj..chavan@gmail.com`, `123@gmail.com` and leading, internal or trailing spaces.
- [ ] Try mismatched passwords and a short password. Register once with a good password. Repeat with changed email capitalization. Confirm the duplicate message. Sign in with mixed case, then try an incorrect password.
- [ ] Disable JavaScript and submit bad values. The server must reject them. Test a valid manual query, then enable JavaScript again.
- [ ] On Discover, try `1234`, `000000`, `@#$%`, `!!!` and whitespace. Then try an unrecognized string of letters. Verify the invalid and unrecognized messages are different and neither search appears in history.
- [ ] Check `Wakad, Pune`, `Kharghar, Navi Mumbai`, `Sector 17, Vashi`, `Phase 1, Hinjawadi`, `Andheri West, Mumbai` and `7th Street, Pune`. Each should reach verification. Google decides whether an address exists. Select an autocomplete suggestion and compare the search card with the results card.
- [ ] Try a shared place name. If several choices appear, choose the second one and verify the full address. Try changing the location before submitting the search.
- [ ] Allow location access. Compare the displayed address to your actual area and check that missing fields remain hidden. Choose a small radius and inspect distances. Change to a manual area and confirm the previous location disappears.
- [ ] Deny permission, then test an unavailable position or timeout with browser tools. Recover by typing an area. To retry GPS, restore permission in site settings.
- [ ] Use a restrictive rating, price, keyword or vegetarian filter in a verified area. Check that an empty list shows the restaurant message. Reset filters, open details, save a favourite, check history and remove the favourite.
- [ ] Sign in as an administrator and inspect the dashboard, users and guides. Sign out and confirm a regular account still opens Discover.
- [ ] Test a narrow screen and keyboard navigation. If needed, use a separate test launch without the Google key to verify the safe configuration error. Restore the working launch afterward.

## 6. Complete file inventory for this update

Paths start at the extracted FoodRadar folder. The Maven POM, database schema, repositories, entities, Bootstrap files, demo dataset and Postman collection are unchanged.

| Action | File |
| --- | --- |
| Added | `FoodRadar-Guide.md` |
| Updated | `README.md` |
| Rebuilt | `demo/foodradar.war` |
| Updated | `src/main/java/com/cdac/config/DataInitializer.java` |
| Updated | `src/main/java/com/cdac/config/RestClientConfig.java` |
| Updated | `src/main/java/com/cdac/config/SecurityConfig.java` |
| Updated | `src/main/java/com/cdac/controller/HomeController.java` |
| Updated | `src/main/java/com/cdac/controller/UserController.java` |
| Updated | `src/main/java/com/cdac/dto/AdminUserForm.java` |
| Updated | `src/main/java/com/cdac/dto/LoginRequest.java` |
| Updated | `src/main/java/com/cdac/dto/PlaceSearchRequest.java` |
| Updated | `src/main/java/com/cdac/dto/RegisterRequest.java` |
| Added | `src/main/java/com/cdac/dto/ResolvedLocation.java` |
| Updated | `src/main/java/com/cdac/service/AccountServiceImpl.java` |
| Updated | `src/main/java/com/cdac/service/DemoPlaceCatalog.java` |
| Updated | `src/main/java/com/cdac/service/InputRules.java` |
| Added | `src/main/java/com/cdac/service/LocationException.java` |
| Added | `src/main/java/com/cdac/service/LocationSelections.java` |
| Added | `src/main/java/com/cdac/service/LocationService.java` |
| Updated | `src/main/java/com/cdac/service/PlaceSearchService.java` |
| Updated | `src/main/java/com/cdac/service/PlaceSearchServiceImpl.java` |
| Updated | `src/main/resources/application.properties` |
| Updated | `src/main/resources/static/css/app.css` |
| Updated | `src/main/resources/static/js/app.js` |
| Updated | `src/main/resources/static/js/login-validation.js` |
| Updated | `src/main/webapp/WEB-INF/views/auth/login.jsp` |
| Updated | `src/main/webapp/WEB-INF/views/auth/register.jsp` |
| Updated | `src/main/webapp/WEB-INF/views/fragments/footer.jsp` |
| Added | `src/main/webapp/WEB-INF/views/fragments/location.jsp` |
| Updated | `src/main/webapp/WEB-INF/views/user/results.jsp` |
| Updated | `src/main/webapp/WEB-INF/views/user/search.jsp` |
| Added | `src/test/java/com/cdac/service/LocationServiceTest.java` |
| Added | `src/test/java/com/cdac/service/ValidationTest.java` |
