*As an Anonymous User, I want to filter my event results by date so that I can find something to do "Today" or "This Weekend."*

## Acceptance Criteria (AC)

- [ ] The results page has filter buttons for "Today," "This Weekend," and "Next 7 Days."
- [ ] A "Custom Date" option opens a date picker.
- [ ] Selecting a filter updates the list of events without a full page reload.

## Tasks

- [ ] `Frontend:` Add the filter button components to the results page.
- [ ] `Backend:` Update the `GET /api/events/search` endpoint to accept `start_date` and `end_date` query parameters.
- [ ] `Frontend:` Manage the filter state (e.g., React `useState`) and re-fetch data from the API when filters change.

## Labels
`epic: event-discovery-mvp`, `feature: filtering`, `priority: medium`
