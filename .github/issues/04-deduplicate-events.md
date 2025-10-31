*As a System Administrator, I want a background process to automatically identify and merge duplicate events from different sources so that users do not see the same event multiple times.*

## Acceptance Criteria (AC)

- [ ] A "duplicate event" is defined by a similarity threshold (e.g., >90% similar name + same venue + same date/time).
- [ ] When a duplicate is found, the records are merged into a single "master" event.
- [ ] The master event record stores *all* source URLs (e.g., links to Ticketmaster, Eventbrite, *and* Facebook).

## Tasks

- [ ] `Backend:` Design the database logic for merging (e.g., a "master event" table or "canonical_id" field).
- [ ] `Backend:` Write a utility task that runs *after* all ingestion tasks.
- [ ] `Backend:` Use a library (like `fuzzywuzzy`) to compare event names and venue names for similarity.

## Labels
`epic: data-aggregation`, `feature: data-normalization`, `priority: high`
