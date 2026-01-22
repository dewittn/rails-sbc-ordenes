# Migration from Rails 2.3

This application was upgraded from Rails 2.3.10 to Rails 4.2 in 2025. Key changes:

- `before_filter` → `before_action`
- Direct params → Strong Parameters
- Old validation syntax → New validators
- Old routing syntax → New DSL
- Asset pipeline for CSS/JS
- Paperclip with content type validation
