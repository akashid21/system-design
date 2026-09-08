source "https://rubygems.org"

ruby "3.3.0"

gem "rails", "~> 7.1"
gem "pg", "~> 1.5"           # PostgreSQL adapter
gem "puma", ">= 5.0"

gem "sprockets-rails"
gem "importmap-rails"

gem "dry-struct"             # Value objects / typed structs
gem "dry-validation"         # Input validation (great for domain rules)
gem "dry-monads"             # Result/Maybe monads — useful for service objects
gem "interactor"             # Service object / command pattern
gem "wisper"                 # Observer / pub-sub pattern

group :development, :test do
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "faker"
  gem "pry-rails"
  gem "pry-byebug"
  gem "rubocop", require: false
  gem "rubocop-rails", require: false
end

group :development do
  gem "web-console"
  gem "rack-mini-profiler"
end
gem "bootsnap", "~> 1.26"
