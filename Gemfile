source "https://rubygems.org"

ruby ">= 3.3.0"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 7.2.0"
# The original asset pipeline for Rails
gem "sprockets-rails"
# Use postgresql as the database for Active Record
gem "pg", "~> 1.5"
# Use the Puma web server
gem "puma", ">= 5.0"
# Build JSON APIs with ease
gem "jbuilder", "~> 2.11"
# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false
# Authentication
gem "devise", "~> 4.9"

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[windows jruby]
