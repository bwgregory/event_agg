*As a System Administrator, I want to automatically fetch all relevant events from the Ticketmaster API on a daily schedule so that the database is populated with major, ticketed events for users to discover.*

## Acceptance Criteria (AC)

- [ ] A background task (e.g., Celery) runs successfully once every 24 hours.
- [ ] The task authenticates with the Ticketmaster API using a secure API key.
- [ ] The task pulls events for a predefined set of major locations/zip codes.
- [ ] Event data (name, date, time, venue, source URL, image) is correctly mapped to the internal database schema.
- [ ] The task is idempotent (running it multiple times doesn't create duplicate events).

## Tasks

- [ ] `Dev:` Research and acquire Ticketmaster API developer keys.
- [ ] `Backend:` Define the `Event` and `Venue` tables in the PostgreSQL database.
- [ ] `Backend:` Set up a task queue (e.g., Celery with Redis) for background jobs.
- [ ] `Backend:` Write the Python script to call the Ticketmaster API, parse the JSON response, and map data to the `Event` model.
- [ ] `Ops:` Schedule the task to run on a daily cron.

## Labels
`epic: data-aggregation`, `feature: api-ingestion`, `priority: high`
