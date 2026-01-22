# Development Guide

## Commands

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

## Data Import

To import data from the old Rails 2.3 production database:

```bash
# Export from old production
mysqldump -u user -p ordenes_pro > ordenes_backup.sql

# Import into Docker MySQL
docker-compose exec -T db mysql -u ordenes -pordenes_password ordenes_development < ordenes_backup.sql
```
