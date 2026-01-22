# Ordenes - Order Management System

During a January-February 2011 trip to Panama, I built Ordenes as the third component of the S.B.C. Panamá business management suite. After [Inventario](https://github.com/dewittn/rails-sbc-inventario) (inventory management) and [Diseños](https://github.com/dewittn/rails-sbc-disenos) (design file management) were running in production, the next bottleneck was order tracking itself: capturing client information, managing urgency, and linking orders to the inventory items and designs being used.

I developed Ordenes to beta stage with working features and testing. The application was technically complete. But I moved away from active work with S.B.C. before completing the rollout and user training, so it never served production users.

This codebase represents something different from [Inventario](https://github.com/dewittn/rails-sbc-inventario) and [Diseños](https://github.com/dewittn/rails-sbc-disenos): not a system that proved itself over years of use, but a snapshot of development-in-progress. It shows the scaffolding and initial implementation before real users shape what a system becomes.

In 2025, I resurrected this Rails 2.x application using Claude Code, migrating it to Rails 4.2 as part of preserving the complete S.B.C. suite.

Read the full [S.B.C. Panamá case study](https://nelsonroberto.com/portfolio/sbc-panama/).

## What This Project Demonstrates

**Part of a larger system.** Ordenes was one of 5 applications in the S.B.C. business management suite totaling 15,400 lines of code and 441 commits across 42 months. I built and maintained all of it remotely while traveling between Boston and Panama.

**Shipping vs. building.** [Inventario](https://github.com/dewittn/rails-sbc-inventario) and [Diseños](https://github.com/dewittn/rails-sbc-disenos) continued serving the business for years while Ordenes remained in the repository. The code worked; the deployment didn't happen. Production longevity requires more than working code. It requires solving problems urgent enough to justify deployment effort and ongoing support.

**Honest documentation.** Not every project component reaches production. Ordenes worked technically but didn't ship for timing and resource reasons, not because it was poorly built. Real portfolios have unfinished work, and that's worth acknowledging.

## Screenshots

![Home screen showing business listing and recent orders](doc/images/ordenes-home-screen.png)
*Home screen with alphabetical business navigation and recent orders*

![New order form](doc/images/ordenes-new-order.png)
*Order creation with type selection, file uploads, and date tracking*

![Early UI/UX mockup](doc/images/ordenes-UI-UX-mockup.jpg)
*Whiteboard mockup from the original design process*

## Technical Details

**Stack:** Ruby 2.4.x, Rails 4.2.11.3 (migrated from Rails 2.3), MySQL 5.7+, Docker

**Original Implementation (2011):**
- Paperclip for file attachments
- Spanish language support (default locale)
- RESTful resource architecture
- Standard Rails 2.3 patterns (before asset pipeline)

**Application Structure:**
- Businesses — Companies/organizations that place orders
- Contacts — People within businesses (clients, decision makers)
- Orders — Order tracking with images and design files
- Types — Order type categories (embroidery, silk screening, etc.)

**Features:**
- File uploads for orders (reference images and design files)
- Alphabetical business browsing
- Order urgency tracking
- Spanish language interface

## Quick Start

### Prerequisites

- Docker and Docker Compose
- Or: Ruby 2.4.x, MySQL 5.7+

### Installation

```bash
# Copy environment file
cp .env.example .env

# Start the application
docker-compose up -d

# Create and migrate the database
docker-compose exec web rake db:create db:migrate db:seed

# Access at http://localhost:3000
```

## Documentation

- [Development Guide](docs/development.md) — Commands, testing, data import
- [Migration Notes](docs/migration.md) — Rails 2.3 to 4.2 upgrade details

## AI Usage

This project was resurrected and migrated from Rails 2.3 to Rails 4.2 in 2025 using Claude Code (Sonnet 4.5). The AI assisted with updating deprecated Rails patterns, implementing strong parameters, modernizing the routing DSL, and setting up Docker containerization. The original application logic and business domain from 2011 remained intact.

## License

MIT
