*As a Logged-in User, I want to see a "My Feed" page that shows me upcoming events *only* from my followed artists so that I can quickly see if any of my favorite bands are coming to town.*

## Acceptance Criteria (AC)

- [ ] The default homepage for a logged-in user is a "My Feed" tab.
- [ ] This feed only shows events where the event name (or performer) matches an artist in the user's followed list.
- [ ] The feed is still filtered by the user's saved location.

## Tasks

- [ ] `Frontend:` Design and build the "My Feed" page.
- [ ] `Backend:` Create a new endpoint `GET /api/feed` (which requires authentication).
- [ ] `Backend:` Write the complex query to join `Events`, `Venues`, and `User_Followed_Artists`.
- [ ] `Frontend:` Have the "My Feed" page fetch data from this new endpoint.

## Labels
`epic: user-personalization`, `feature: my-feed`, `priority: low`, `post-mvp`
