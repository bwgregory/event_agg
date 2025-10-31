# Event Aggregator: Project Backlog

This document contains the complete project backlog for the Event Aggregator platform, organized by Epic and Feature.

## 🚀 Epic 1: Data Aggregation Pipeline

### Feature 1.1: Official API Ingestion

#### Issue #1: [TICKETMASTER] Automatically fetch events
*As a System Administrator, I want to automatically fetch all relevant events from the Ticketmaster API on a daily schedule so that the database is populated with major, ticketed events for users to discover.*

**Acceptance Criteria (AC):**
- [ ] A background task (e.g., Celery) runs successfully once every 24 hours.
- [ ] The task authenticates with the Ticketmaster API using a secure API key.
- [ ] The task pulls events for a predefined set of major locations/zip codes.
- [ ] Event data (name, date, time, venue, source URL, image) is correctly mapped to the internal database schema.
- [ ] The task is idempotent (running it multiple times doesn't create duplicate events).

**Tasks:**
- [ ] `Dev:` Research and acquire Ticketmaster API developer keys.
- [ ] `Backend:` Define the `Event` and `Venue` tables in the PostgreSQL database.
- [ ] `Backend:` Set up a task queue (e.g., Celery with Redis) for background jobs.
- [ ] `Backend:` Write the Python script to call the Ticketmaster API, parse the JSON response, and map data to the `Event` model.
- [ ] `Ops:` Schedule the task to run on a daily cron.

---

#### Issue #2: [EVENTBRITE] Automatically fetch events
*As a System Administrator, I want to automatically fetch all relevant events from the Eventbrite API on a daily schedule so that the database is populated with a wide variety of community and paid events.*

**Acceptance Criteria (AC):**
- [ ] (Same as Ticketmaster, but for the Eventbrite API).

**Tasks:**
- [ ] `Dev:` Research and acquire Eventbrite API developer keys.
- [ ] `Backend:` Write a new task script for the Eventbrite API, mapping its unique data structure to the same `Event` model.
- [ ] `Ops:` Schedule the task to run (staggered from the Ticketmaster task).

---

### Feature 1.2: Third-Party Scraper Ingestion (Facebook)

#### Issue #3: [FACEBOOK] Ingest data from Apify
*As a System Administrator, I want to run a daily task to pull public Facebook event data from the Apify "Facebook Events Scraper" so that users can discover local music and community events that are not listed on major ticketing platforms.*

**Acceptance Criteria (AC):**
- [ ] A background task successfully calls the Apify API with the correct location parameters.
- [ ] The task retrieves the JSON output from the Apify actor's run.
- [ ] The raw JSON data is parsed and mapped to the internal `Event` and `Venue` database models.
- [ ] A link to the original Facebook event is preserved.

**Tasks:**
- [ ] `Dev:` Create an Apify account and subscribe to the "Facebook Events Scraper" actor.
- [ ] `Backend:` Write a Python script (Celery task) to programmatically run the Apify actor and fetch its results.
- [ ] `Backend:` Develop the data-mapping logic to handle the (potentially messy) scraped JSON data.
- [ ] `Ops:` Schedule the task.

---

### Feature 1.3: Data Normalization and De-duplication

#### Issue #4: [DATABASE] De-duplicate events
*As a System Administrator, I want a background process to automatically identify and merge duplicate events from different sources so that users do not see the same event multiple times.*

**Acceptance Criteria (AC):**
- [ ] A "duplicate event" is defined by a similarity threshold (e.g., >90% similar name + same venue + same date/time).
- [ ] When a duplicate is found, the records are merged into a single "master" event.
- [ ] The master event record stores *all* source URLs (e.g., links to Ticketmaster, Eventbrite, *and* Facebook).

**Tasks:**
- [ ] `Backend:` Design the database logic for merging (e.g., a "master event" table or "canonical_id" field).
- [ ] `Backend:` Write a utility task that runs *after* all ingestion tasks.
- [ ] `Backend:` Use a library (like `fuzzywuzzy`) to compare event names and venue names for similarity.

---
---

## 🌎 Epic 2: Event Discovery MVP (Anonymous User)

### Feature 2.1: Location-Based Event Search

#### Issue #5: [FRONTEND] Implement location search
*As an Anonymous User, I want to enter my city or zip code on the homepage so that I can see a list of all upcoming events near me.*

**Acceptance Criteria (AC):**
- [ ] The homepage prominently features a single search bar for "City or Zip Code."
- [ ] Entering a valid location and hitting "Search" navigates to the event results page.
- [ ] The results page displays a list of events, sorted by date (soonest first).
- [ ] The search implicitly uses a default radius (e.g., "within 25 miles").
- [ ] Each event is displayed as a "Card" with the Event Name, Date, Venue, and an Image.

**Tasks:**
- [ ] `Frontend:` Build the homepage component with the search bar (React).
- [ ] `Backend:` Create the primary API endpoint: `GET /api/events/search?location=...`.
- [ ] `Backend:` Implement a geocoding utility (e.g., using `geopy`) to turn a text location into latitude/longitude.
- [ ] `Backend:` Implement the PostGIS query to find all events within a 25-mile radius.
- [ ] `Frontend:` Build the event results page (React).
- [ ] `Frontend:` Build the reusable "Event Card" component.

---

### Feature 2.2: Event Filtering

#### Issue #6: [FRONTEND] Implement date filters
*As an Anonymous User, I want to filter my event results by date so that I can find something to do "Today" or "This Weekend."*

**Acceptance Criteria (AC):**
- [ ] The results page has filter buttons for "Today," "This Weekend," and "Next 7 Days."
- [ ] A "Custom Date" option opens a date picker.
- [ ] Selecting a filter updates the list of events without a full page reload.

**Tasks:**
- [ ] `Frontend:` Add the filter button components to the results page.
- [ ] `Backend:` Update the `GET /api/events/search` endpoint to accept `start_date` and `end_date` query parameters.
- [ ] `Frontend:` Manage the filter state (e.g., React `useState`) and re-fetch data from the API when filters change.

---

#### Issue #7: [BACKEND/FRONTEND] Implement category filters
*As an Anonymous User, I want to filter my event results by category (e.g., "Music," "Arts," "Food") so that I only see events I'm interested in.*

**Acceptance Criteria (AC):**
- [ ] The results page has filter toggles/checkboxes for top-level categories.
- [ ] Selecting a category updates the list of events.

**Tasks:**
- [ ] `Backend:` (Dependent on Epic 1) Implement "category mapping" logic during data ingestion.
- [ ] `Backend:` Update the `GET /api/events/search` endpoint to accept `category` query parameters.
- [ ] `Frontend:` Add the category filter components to the results page.

---

### Feature 2.3: "Add to Calendar"

#### Issue #8: [CORE] Implement "Add to Calendar"
*As an Anonymous User, I want an "Add to Calendar" button for every event so that I can easily add the event to my personal calendar.*

**Acceptance Criteria (AC):**
- [ ] Every Event Card has an "Add to Calendar" button or icon.
- [ ] Clicking the button downloads a valid `.ics` (iCalendar) file.
- [ ] The `.ics` file contains the correct event name, date, time, and venue/location.
- [ ] The file's description field includes a "Sourced from..." link back to the original event page.

**Tasks:**
- [ ] `Backend:` Create a new API endpoint: `GET /api/events/{event_id}/calendar`.
- [ ] `Backend:` Add a Python library (like `ics`) to dynamically generate an `.ics` file.
- [ ] `Backend:` The endpoint will fetch the event's details from the database and return the file as a "file download" response.
- [ ] `Frontend:` The "Add to Calendar" button will be a simple `<a href="...">` link to this API endpoint.

---
---

## 🎧 Epic 3: User Personalization (Post-MVP)

*This epic can be developed after the initial MVP launch.*

### Feature 3.1: Spotify Authentication

#### Issue #9: [AUTH] Implement Spotify Login
*As a New User, I want to sign up for an account by connecting my Spotify profile so that the app can learn what artists I like.*

**Acceptance Criteria (AC):**
- [ ] A "Login with Spotify" button is present in the site header.
- [ ] Clicking it initiates the Spotify OAuth 2.0 flow.
- [ ] The user is asked to grant permission to "view your followed artists and top artists."
- [ ] On successful login, a `User` account is created in the database.
- [ ] The app securely stores the necessary access and refresh tokens.

**Tasks:**
- [ ] `Dev:` Register the application in the Spotify Developer Dashboard.
- [ ] `Backend:` Create the `User` table in the database.
- [ ] `Backend:` Implement the `POST /auth/spotify/callback` endpoint.
- [ ] `Frontend:` Add the "Login" button and handle the client-side redirect.

---

### Feature 3.2: Personalized Artist Following

#### Issue #10: [BACKEND] Auto-import Spotify artists
*As a Logged-in User, I want the app to automatically import my followed artists from Spotify so that I don't have to manually add hundreds of artists.*

**Acceptance Criteria (AC):**
- [ ] Immediately after the first login, a background task is triggered.
- [ ] The task calls the Spotify API to get all of the user's followed artists.
- [ ] A `User_Followed_Artists` join table is populated.

**Tasks:**
- [ ] `Backend:` Create the `User_Followed_Artists` join table.
- [ ] `Backend:` Write a service that uses the user's stored Spotify token to call the `/v1/me/following?type=artist` endpoint.
- [ ] `Backend:` Add this service to a background task (Celery).

---

### Feature 3.3: The "My Feed" Page

#### Issue #11: [FRONTEND] Build "My Feed" page
*As a Logged-in User, I want to see a "My Feed" page that shows me upcoming events *only* from my followed artists so that I can quickly see if any of my favorite bands are coming to town.*

**Acceptance Criteria (AC):**
- [ ] The default homepage for a logged-in user is a "My Feed" tab.
- [ ] This feed only shows events where the event name (or performer) matches an artist in the user's followed list.
- [ ] The feed is still filtered by the user's saved location.

**Tasks:**
- [ ] `Frontend:` Design and build the "My Feed" page.
- [ ] `Backend:` Create a new endpoint `GET /api/feed` (which requires authentication).
- [ ] `Backend:` Write the complex query to join `Events`, `Venues`,and `User_Followed_Artists`.
- [ ] `Frontend:` Have the "My Feed" page fetch data from this new endpoint.

---

## Issue Summary

**Total Issues:** 11

**By Epic:**
- Epic 1 (Data Aggregation Pipeline): 4 issues
- Epic 2 (Event Discovery MVP): 4 issues
- Epic 3 (User Personalization): 3 issues

**By Priority:**
- High: 5 issues
- Medium: 3 issues
- Low: 3 issues (Post-MVP)
