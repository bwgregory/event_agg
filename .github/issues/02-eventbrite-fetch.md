*As a System Administrator, I want to automatically fetch all relevant events from the Eventbrite API on a daily schedule so that the database is populated with a wide variety of community and paid events.*

## Acceptance Criteria (AC)

- [ ] A background task (e.g., Celery) runs successfully once every 24 hours.
- [ ] The task authenticates with the Eventbrite API using a secure API key.
- [ ] The task pulls events for a predefined set of major locations/zip codes.
- [ ] Event data (name, date, time, venue, source URL, image) is correctly mapped to the internal database schema.
- [ ] The task is idempotent (running it multiple times doesn't create duplicate events).

## Tasks

- [ ] `Dev:` Research and acquire Eventbrite API developer keys.
- [ ] `Backend:` Write a new task script for the Eventbrite API, mapping its unique data structure to the same `Event` model.
- [ ] `Ops:` Schedule the task to run (staggered from the Ticketmaster task).

## Labels
`epic: data-aggregation`, `feature: api-ingestion`, `priority: high`
