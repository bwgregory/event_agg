*As a Logged-in User, I want the app to automatically import my followed artists from Spotify so that I don't have to manually add hundreds of artists.*

## Acceptance Criteria (AC)

- [ ] Immediately after the first login, a background task is triggered.
- [ ] The task calls the Spotify API to get all of the user's followed artists.
- [ ] A `User_Followed_Artists` join table is populated.

## Tasks

- [ ] `Backend:` Create the `User_Followed_Artists` join table.
- [ ] `Backend:` Write a service that uses the user's stored Spotify token to call the `/v1/me/following?type=artist` endpoint.
- [ ] `Backend:` Add this service to a background task (Celery).

## Labels
`epic: user-personalization`, `feature: artist-following`, `priority: low`, `post-mvp`
