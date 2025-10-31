# GitHub Repository Setup Instructions

This guide will help you create a GitHub repository for the Event Aggregator project and populate it with all the issues from your project backlog.

## Prerequisites

1. **GitHub Account**: Make sure you have a GitHub account
2. **GitHub CLI**: Install the GitHub CLI tool
   - Download from: https://cli.github.com/
   - Or install via winget: `winget install --id GitHub.cli`

## Setup Steps

### Option A: Automated Setup (Recommended)

1. **Authenticate with GitHub CLI**
   ```powershell
   gh auth login
   ```
   Follow the prompts to authenticate with your GitHub account.

2. **Run the setup script**
   ```powershell
   cd c:\Dev\event_agg
   .\setup-github.ps1
   ```

   This script will:
   - Create a new public repository called `event_agg`
   - Push your initial commit with README and .gitignore
   - Create all the necessary labels for issue organization
   - Create 11 GitHub issues from your project backlog

3. **Visit your new repository**
   Navigate to `https://github.com/YOUR_USERNAME/event_agg` to see your project!

### Option B: Manual Setup

If you prefer to do things manually or need more control:

#### 1. Create the Repository on GitHub

**Via GitHub CLI:**
```powershell
gh repo create event_agg --public --description "Event discovery platform aggregating events from multiple sources with personalized recommendations" --confirm
```

**Or via GitHub Web:**
- Go to https://github.com/new
- Repository name: `event_agg`
- Description: "Event discovery platform aggregating events from multiple sources with personalized recommendations"
- Set to Public
- Do NOT initialize with README (we already have one)
- Click "Create repository"

#### 2. Push Your Local Repository

```powershell
cd c:\Dev\event_agg
git add .
git commit -m "Initial commit: Project setup with README and issue templates"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/event_agg.git
git push -u origin main
```

#### 3. Create Labels (Optional but Recommended)

This helps organize your issues by epic, feature, and priority:

```powershell
gh label create "epic: data-aggregation" --color "0E8A16"
gh label create "epic: event-discovery-mvp" --color "1D76DB"
gh label create "epic: user-personalization" --color "5319E7"
gh label create "feature: api-ingestion" --color "C2E0C6"
gh label create "feature: scraper-ingestion" --color "C2E0C6"
gh label create "feature: data-normalization" --color "C2E0C6"
gh label create "feature: location-search" --color "BFD4F2"
gh label create "feature: filtering" --color "BFD4F2"
gh label create "feature: add-to-calendar" --color "BFD4F2"
gh label create "feature: spotify-auth" --color "D4C5F9"
gh label create "feature: artist-following" --color "D4C5F9"
gh label create "feature: my-feed" --color "D4C5F9"
gh label create "priority: high" --color "D93F0B"
gh label create "priority: medium" --color "FBCA04"
gh label create "priority: low" --color "0E8A16"
gh label create "post-mvp" --color "EDEDED"
```

#### 4. Create Issues

You can create issues one by one using the GitHub CLI:

```powershell
# Epic 1: Data Aggregation Pipeline
gh issue create --title "[TICKETMASTER] Automatically fetch events" --body-file ".github/issues/01-ticketmaster-fetch.md" --label "epic: data-aggregation,feature: api-ingestion,priority: high"

gh issue create --title "[EVENTBRITE] Automatically fetch events" --body-file ".github/issues/02-eventbrite-fetch.md" --label "epic: data-aggregation,feature: api-ingestion,priority: high"

gh issue create --title "[FACEBOOK] Ingest data from Apify" --body-file ".github/issues/03-facebook-apify.md" --label "epic: data-aggregation,feature: scraper-ingestion,priority: high"

gh issue create --title "[DATABASE] De-duplicate events" --body-file ".github/issues/04-deduplicate-events.md" --label "epic: data-aggregation,feature: data-normalization,priority: high"

# Epic 2: Event Discovery MVP
gh issue create --title "[FRONTEND] Implement location search" --body-file ".github/issues/05-location-search.md" --label "epic: event-discovery-mvp,feature: location-search,priority: high"

gh issue create --title "[FRONTEND] Implement date filters" --body-file ".github/issues/06-date-filters.md" --label "epic: event-discovery-mvp,feature: filtering,priority: medium"

gh issue create --title "[BACKEND/FRONTEND] Implement category filters" --body-file ".github/issues/07-category-filters.md" --label "epic: event-discovery-mvp,feature: filtering,priority: medium"

gh issue create --title "[CORE] Implement Add to Calendar" --body-file ".github/issues/08-add-to-calendar.md" --label "epic: event-discovery-mvp,feature: add-to-calendar,priority: medium"

# Epic 3: User Personalization (Post-MVP)
gh issue create --title "[AUTH] Implement Spotify Login" --body-file ".github/issues/09-spotify-login.md" --label "epic: user-personalization,feature: spotify-auth,priority: low,post-mvp"

gh issue create --title "[BACKEND] Auto-import Spotify artists" --body-file ".github/issues/10-spotify-artists.md" --label "epic: user-personalization,feature: artist-following,priority: low,post-mvp"

gh issue create --title "[FRONTEND] Build My Feed page" --body-file ".github/issues/11-my-feed.md" --label "epic: user-personalization,feature: my-feed,priority: low,post-mvp"
```

**Or via GitHub Web:**
- Go to your repository's Issues tab
- Click "New issue"
- Copy the title and body content from each `.md` file in `.github/issues/`
- Add the appropriate labels
- Click "Submit new issue"
- Repeat for all 11 issues

## Using GitHub Projects (Optional)

To create a project board for better task management:

1. Go to your repository on GitHub
2. Click on "Projects" tab
3. Click "New project"
4. Choose a template (e.g., "Board" or "Table")
5. Name it "Event Aggregator Development"
6. Add your issues to the project board
7. Organize them by Epic or Status (To Do, In Progress, Done)

## Next Steps

After setting up your repository:

1. **Configure branch protection** (Settings → Branches → Add rule for `main`)
2. **Set up CI/CD** pipelines (when you have code to test)
3. **Invite collaborators** (Settings → Collaborators)
4. **Create milestones** for each Epic
5. **Link issues to pull requests** as you work on features

## Troubleshooting

### "gh: command not found"
- Make sure GitHub CLI is installed and added to your PATH
- Restart your terminal after installation

### Authentication issues
- Run `gh auth login` and follow the prompts
- Make sure you grant the necessary permissions

### Permission denied when pushing
- Check that you've added the correct remote URL
- Verify your GitHub authentication

## Additional Resources

- [GitHub CLI Manual](https://cli.github.com/manual/)
- [GitHub Issues Documentation](https://docs.github.com/en/issues)
- [GitHub Projects Documentation](https://docs.github.com/en/issues/planning-and-tracking-with-projects)
