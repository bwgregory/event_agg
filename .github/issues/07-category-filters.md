*As an Anonymous User, I want to filter my event results by category (e.g., "Music," "Arts," "Food") so that I only see events I'm interested in.*

## Acceptance Criteria (AC)

- [ ] The results page has filter toggles/checkboxes for top-level categories.
- [ ] Selecting a category updates the list of events.

## Tasks

- [ ] `Backend:` (Dependent on Epic 1) Implement "category mapping" logic during data ingestion.
- [ ] `Backend:` Update the `GET /api/events/search` endpoint to accept `category` query parameters.
- [ ] `Frontend:` Add the category filter components to the results page.

## Labels
`epic: event-discovery-mvp`, `feature: filtering`, `priority: medium`
