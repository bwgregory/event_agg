*As a New User, I want to sign up for an account by connecting my Spotify profile so that the app can learn what artists I like.*

## Acceptance Criteria (AC)

- [ ] A "Login with Spotify" button is present in the site header.
- [ ] Clicking it initiates the Spotify OAuth 2.0 flow.
- [ ] The user is asked to grant permission to "view your followed artists and top artists."
- [ ] On successful login, a `User` account is created in the database.
- [ ] The app securely stores the necessary access and refresh tokens.

## Tasks

- [ ] `Dev:` Register the application in the Spotify Developer Dashboard.
- [ ] `Backend:` Create the `User` table in the database.
- [ ] `Backend:` Implement the `POST /auth/spotify/callback` endpoint.
- [ ] `Frontend:` Add the "Login" button and handle the client-side redirect.

## Labels
`epic: user-personalization`, `feature: spotify-auth`, `priority: low`, `post-mvp`
