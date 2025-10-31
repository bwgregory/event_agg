*As an Anonymous User, I want an "Add to Calendar" button for every event so that I can easily add the event to my personal calendar.*

## Acceptance Criteria (AC)

- [ ] Every Event Card has an "Add to Calendar" button or icon.
- [ ] Clicking the button downloads a valid `.ics` (iCalendar) file.
- [ ] The `.ics` file contains the correct event name, date, time, and venue/location.
- [ ] The file's description field includes a "Sourced from..." link back to the original event page.

## Tasks

- [ ] `Backend:` Create a new API endpoint: `GET /api/events/{event_id}/calendar`.
- [ ] `Backend:` Add a Python library (like `ics`) to dynamically generate an `.ics` file.
- [ ] `Backend:` The endpoint will fetch the event's details from the database and return the file as a "file download" response.
- [ ] `Frontend:` The "Add to Calendar" button will be a simple `<a href="...">` link to this API endpoint.

## Labels
`epic: event-discovery-mvp`, `feature: add-to-calendar`, `priority: medium`
