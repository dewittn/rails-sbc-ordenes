FROM ruby:2.6.10-slim-bullseye

# Install dependencies
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    default-libmysqlclient-dev \
    default-mysql-client \
    nodejs \
    imagemagick \
    git \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Update RubyGems and install bundler compatible with Rails 4.2 (requires bundler < 2.0)
RUN gem update --system 3.3.22 && \
    gem uninstall bundler -a -x && \
    gem install bundler -v '1.17.3'

# Copy Gemfile first for better caching
COPY Gemfile Gemfile.lock* ./
RUN bundle _1.17.3_ install --jobs 4 --retry 3

# Copy application code
COPY . .

# Expose port
EXPOSE 3000

# Start server
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]
