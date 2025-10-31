*As an Anonymous User, I want to enter my city or zip code on the homepage so that I can see a list of all upcoming events near me.*

## Acceptance Criteria (AC)

- [ ] The homepage prominently features a single search bar for "City or Zip Code."
- [ ] Entering a valid location and hitting "Search" navigates to the event results page.
- [ ] The results page displays a list of events, sorted by date (soonest first).
- [ ] The search implicitly uses a default radius (e.g., "within 25 miles").
- [ ] Each event is displayed as a "Card" with the Event Name, Date, Venue, and an Image.

## Tasks

- [ ] `Frontend:` Build the homepage component with the search bar (React).
- [ ] `Backend:` Create the primary API endpoint: `GET /api/events/search?location=...`.
- [ ] `Backend:` Implement a geocoding utility (e.g., using `geopy`) to turn a text location into latitude/longitude.
- [ ] `Backend:` Implement the PostGIS query to find all events within a 25-mile radius.
- [ ] `Frontend:` Build the event results page (React).
- [ ] `Frontend:` Build the reusable "Event Card" component.

## Labels
`epic: event-discovery-mvp`, `feature: location-search`, `priority: high`
