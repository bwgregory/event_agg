# GitHub Repository and Issues Setup Script
# This script uses the GitHub CLI (gh) to create the repository and issues
# Make sure you have GitHub CLI installed and authenticated: https://cli.github.com/

# Step 1: Create the GitHub repository
# Replace YOUR_USERNAME with your actual GitHub username
Write-Host "Creating GitHub repository..." -ForegroundColor Green
gh repo create event_agg --public --description "Event discovery platform aggregating events from multiple sources with personalized recommendations" --confirm

# Step 2: Add remote and push initial commit
Write-Host "Adding remote and pushing initial commit..." -ForegroundColor Green
git add .
git commit -m "Initial commit: Project setup with README and issue templates"
git branch -M main
git remote add origin https://github.com/bwgregory/event_agg.git
git push -u origin main

# Step 3: Create labels for better issue organization
Write-Host "Creating labels..." -ForegroundColor Green
gh label create "epic: data-aggregation" --color "0E8A16" --description "Epic 1: Data Aggregation Pipeline"
gh label create "epic: event-discovery-mvp" --color "1D76DB" --description "Epic 2: Event Discovery MVP"
gh label create "epic: user-personalization" --color "5319E7" --description "Epic 3: User Personalization"
gh label create "feature: api-ingestion" --color "C2E0C6" --description "Official API integrations"
gh label create "feature: scraper-ingestion" --color "C2E0C6" --description "Web scraping integrations"
gh label create "feature: data-normalization" --color "C2E0C6" --description "Data normalization and deduplication"
gh label create "feature: location-search" --color "BFD4F2" --description "Location-based search"
gh label create "feature: filtering" --color "BFD4F2" --description "Event filtering"
gh label create "feature: add-to-calendar" --color "BFD4F2" --description "Add to calendar functionality"
gh label create "feature: spotify-auth" --color "D4C5F9" --description "Spotify authentication"
gh label create "feature: artist-following" --color "D4C5F9" --description "Artist following"
gh label create "feature: my-feed" --color "D4C5F9" --description "Personalized feed"
gh label create "priority: high" --color "D93F0B" --description "High priority"
gh label create "priority: medium" --color "FBCA04" --description "Medium priority"
gh label create "priority: low" --color "0E8A16" --description "Low priority"
gh label create "post-mvp" --color "EDEDED" --description "Post-MVP feature"

# Step 4: Create issues from the markdown files
Write-Host "Creating GitHub issues..." -ForegroundColor Green

gh issue create --title "[TICKETMASTER] Automatically fetch events" `
    --body-file ".github/issues/01-ticketmaster-fetch.md" `
    --label "epic: data-aggregation,feature: api-ingestion,priority: high"

gh issue create --title "[EVENTBRITE] Automatically fetch events" `
    --body-file ".github/issues/02-eventbrite-fetch.md" `
    --label "epic: data-aggregation,feature: api-ingestion,priority: high"

gh issue create --title "[FACEBOOK] Ingest data from Apify" `
    --body-file ".github/issues/03-facebook-apify.md" `
    --label "epic: data-aggregation,feature: scraper-ingestion,priority: high"

gh issue create --title "[DATABASE] De-duplicate events" `
    --body-file ".github/issues/04-deduplicate-events.md" `
    --label "epic: data-aggregation,feature: data-normalization,priority: high"

gh issue create --title "[FRONTEND] Implement location search" `
    --body-file ".github/issues/05-location-search.md" `
    --label "epic: event-discovery-mvp,feature: location-search,priority: high"

gh issue create --title "[FRONTEND] Implement date filters" `
    --body-file ".github/issues/06-date-filters.md" `
    --label "epic: event-discovery-mvp,feature: filtering,priority: medium"

gh issue create --title "[BACKEND/FRONTEND] Implement category filters" `
    --body-file ".github/issues/07-category-filters.md" `
    --label "epic: event-discovery-mvp,feature: filtering,priority: medium"

gh issue create --title "[CORE] Implement Add to Calendar" `
    --body-file ".github/issues/08-add-to-calendar.md" `
    --label "epic: event-discovery-mvp,feature: add-to-calendar,priority: medium"

gh issue create --title "[AUTH] Implement Spotify Login" `
    --body-file ".github/issues/09-spotify-login.md" `
    --label "epic: user-personalization,feature: spotify-auth,priority: low,post-mvp"

gh issue create --title "[BACKEND] Auto-import Spotify artists" `
    --body-file ".github/issues/10-spotify-artists.md" `
    --label "epic: user-personalization,feature: artist-following,priority: low,post-mvp"

gh issue create --title "[FRONTEND] Build My Feed page" `
    --body-file ".github/issues/11-my-feed.md" `
    --label "epic: user-personalization,feature: my-feed,priority: low,post-mvp"

Write-Host "Done! Repository and issues created successfully." -ForegroundColor Green
Write-Host "Visit your repository: https://github.com/YOUR_USERNAME/event_agg" -ForegroundColor Cyan
