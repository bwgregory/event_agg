# Event Aggregator

A comprehensive event discovery platform that aggregates events from multiple sources (Ticketmaster, Eventbrite, Facebook) and provides personalized recommendations based on user preferences and Spotify listening history.

## 🎯 Project Overview

Event Aggregator helps users discover local events by:
- Automatically fetching events from major ticketing platforms (Ticketmaster, Eventbrite)
- Scraping public Facebook events for community and local music events
- Providing location-based search with intelligent filtering
- Offering personalized event recommendations based on Spotify artist preferences
- De-duplicating events across multiple sources

## 🏗️ Architecture

### Tech Stack
- **Backend**: Python, Django/Flask, PostgreSQL (with PostGIS), Celery, Redis
- **Frontend**: React
- **APIs**: Ticketmaster API, Eventbrite API, Spotify API, Apify (Facebook Events Scraper)
- **Deployment**: TBD

### Key Components
1. **Data Aggregation Pipeline**: Background tasks that fetch and normalize event data from multiple sources
2. **Event Discovery MVP**: Location-based search and filtering for anonymous users
3. **User Personalization**: Spotify-integrated user accounts with personalized event feeds

## 📋 Development Roadmap

### Epic 1: Data Aggregation Pipeline
- Official API integrations (Ticketmaster, Eventbrite)
- Facebook event scraping via Apify
- Data normalization and de-duplication

### Epic 2: Event Discovery MVP
- Location-based event search
- Event filtering (date, category)
- Add to Calendar functionality

### Epic 3: User Personalization (Post-MVP)
- Spotify authentication
- Automatic artist following import
- Personalized "My Feed" page

## 🚀 Getting Started

### Prerequisites
- Python 3.9+
- Node.js 16+
- PostgreSQL with PostGIS extension
- Redis

### Installation
```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/event_agg.git
cd event_agg

# Backend setup (coming soon)
# Frontend setup (coming soon)
```

## 📝 Contributing

Please see our GitHub Issues for the project backlog and current development tasks.

## 📄 License

TBD

## 👥 Team

TBD
