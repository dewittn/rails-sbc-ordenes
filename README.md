# Ordenes - Order Management System

A Rails 4.2 application for managing business orders, contacts, and order tracking.

## Requirements

- Docker and Docker Compose
- Or: Ruby 2.4.x, MySQL 5.7+

## Quick Start with Docker

1. **Copy environment file:**
   ```bash
   cp .env.example .env
   ```

2. **Start the application:**
   ```bash
   docker-compose up -d
   ```

3. **Create and migrate the database:**
   ```bash
   docker-compose exec web rake db:create db:migrate db:seed
   ```

4. **Access the application:**
   Open http://localhost:3000

## Development Commands

```bash
# View logs
docker-compose logs -f web

# Open Rails console
docker-compose exec web rails console

# Run migrations
docker-compose exec web rake db:migrate

# Run tests
docker-compose exec web rspec

# Stop containers
docker-compose down

# Rebuild after Gemfile changes
docker-compose build
```

## Application Structure

- **Businesses** - Companies/organizations
- **Contacts** - People within businesses
- **Orders** - Order tracking with images and design files
- **Types** - Order type categories

## Features

- Spanish language support (default)
- File uploads for orders (images and design files)
- Alphabetical business browsing
- Order urgency tracking

## Migrating from Rails 2.3

This application was upgraded from Rails 2.3.10. Key changes:

- `before_filter` → `before_action`
- Direct params → Strong Parameters
- Old validation syntax → New validators
- Old routing syntax → New DSL
- Asset pipeline for CSS/JS
- Paperclip with content type validation

## Data Import

To import data from the old Rails 2.3 production database:

```bash
# Export from old production
mysqldump -u user -p ordenes_pro > ordenes_backup.sql

# Import into Docker MySQL
docker-compose exec -T db mysql -u ordenes -pordenes_password ordenes_development < ordenes_backup.sql
```

## License

MIT
