FROM ruby:3.3.0

# Install system dependencies
RUN apt-get update -qq && apt-get install -y \
  build-essential \
  libpq-dev \
  libsqlite3-dev \
  nodejs \
  npm \
  git \
  vim \
  curl \
  postgresql-client \
  && rm -rf /var/lib/apt/lists/*

# Install Yarn
RUN npm install -g yarn

# Set working directory
WORKDIR /app

# Install bundler
RUN gem install bundler:2.5.6

# Install Rails
RUN gem install rails -v '~> 7.1'

# Install commonly used gems for LLD practice
RUN gem install \
  rspec \
  rubocop \
  pry \
  pry-byebug \
  rake

# Copy Gemfile if it exists (will be overridden per project)
# Set up a global .irbrc for better REPL experience
RUN echo "require 'irb/completion'" >> ~/.irbrc && \
    echo "IRB.conf[:SAVE_HISTORY] = 1000" >> ~/.irbrc && \
    echo "IRB.conf[:HISTORY_FILE] = '~/.irb_history'" >> ~/.irbrc

# Expose Rails default port
EXPOSE 3000

# Default command: open bash
CMD ["/bin/bash"]