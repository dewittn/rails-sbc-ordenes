source 'https://rubygems.org'

gem 'rails', '4.2.11.3'
gem 'mysql2', '~> 0.4.10'
gem 'sass-rails', '~> 5.0'
gem 'uglifier', '>= 1.3.0'
gem 'coffee-rails', '~> 4.1.0'
gem 'jquery-rails'
gem 'turbolinks'
gem 'jbuilder', '~> 2.0'
gem 'sdoc', '~> 0.4.0', group: :doc

# View layer - use specific version compatible with Rails 4.2
gem 'tilt', '< 2.1'  # haml needs Tilt::ErubisTemplate, removed in tilt 2.1+
gem 'haml', '~> 5.1.0'
gem 'haml-rails', '~> 1.0'

# File attachments
gem 'paperclip', '~> 5.3'

# Pagination
gem 'will_paginate', '~> 3.1'

# Exception notification
gem 'exception_notification', '~> 4.2'

group :development, :test do
  gem 'rspec-rails', '~> 3.5'
  gem 'factory_bot_rails', '~> 4.8'
  gem 'faker'
  gem 'byebug'
end

group :development do
  gem 'web-console', '~> 2.0'
  gem 'spring'
end

group :test do
  gem 'cucumber-rails', '~> 1.5', require: false
  gem 'database_cleaner'
  gem 'capybara'
end
