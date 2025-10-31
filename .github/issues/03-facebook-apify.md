*As a System Administrator, I want to run a daily task to pull public Facebook event data from the Apify "Facebook Events Scraper" so that users can discover local music and community events that are not listed on major ticketing platforms.*

## Acceptance Criteria (AC)

- [ ] A background task successfully calls the Apify API with the correct location parameters.
- [ ] The task retrieves the JSON output from the Apify actor's run.
- [ ] The raw JSON data is parsed and mapped to the internal `Event` and `Venue` database models.
- [ ] A link to the original Facebook event is preserved.

## Tasks

- [ ] `Dev:` Create an Apify account and subscribe to the "Facebook Events Scraper" actor.
- [ ] `Backend:` Write a Python script (Celery task) to programmatically run the Apify actor and fetch its results.
- [ ] `Backend:` Develop the data-mapping logic to handle the (potentially messy) scraped JSON data.
- [ ] `Ops:` Schedule the task.

## Labels
`epic: data-aggregation`, `feature: scraper-ingestion`, `priority: high`
