# BookShare

BookShare is a Ruby on Rails web application for cataloging personal books, sharing selected titles publicly, discovering other users' shared books, and discussing books through comments.

## Features

- **User Authentication**: Sign up, sign in, profile editing, and session management powered by Devise.
- **Personal Library Dashboard**: Create, edit, and delete books with title, author, page count, and a `shareable` visibility toggle.
- **Public Book Feed**: Shareable books appear on the homepage and on user profile pages.
- **Comments**: Authenticated users can post comments on books.

## Tech Stack

- **Ruby**: 3.3+ (see `.ruby-version`)
- **Framework**: Ruby on Rails 7.2
- **Database**: PostgreSQL
- **Authentication**: Devise
- **Web Server**: Puma
- **Asset Pipeline**: Sprockets

## Local Setup

### Prerequisites

- Ruby 3.3+ (e.g. via Homebrew `brew install ruby@3.3`, `rbenv`, or `mise`)
- PostgreSQL 14+ running locally (e.g. `brew services start postgresql@16`)
- Bundler (`gem install bundler`)

### Installation & Running Locally

1. **Clone the repository**

   ```bash
   git clone https://github.com/<your-username>/bookshare.git
   cd bookshare
   ```

2. **Install Ruby dependencies**

   ```bash
   bundle install
   ```

   > On macOS with Homebrew Ruby, make sure `/opt/homebrew/opt/ruby@3.3/bin` is in your `PATH`.

3. **Create and migrate the database**

   ```bash
   bin/rails db:prepare
   ```

   If your local PostgreSQL requires custom connection parameters, copy `.env.example` and set `DATABASE_HOST`, `DATABASE_PORT`, `DATABASE_USERNAME`, or `DATABASE_PASSWORD`.

4. **Start the Rails server**

   ```bash
   bin/rails server
   ```

   Open [http://localhost:3000](http://localhost:3000) in your browser.

### Running Tests

```bash
bin/rails test
```

## Deploying for Free (Render)

Rails applications require a long-running Ruby server and a PostgreSQL database (platforms like Vercel are designed for serverless/frontend workloads and do not natively host standard Rails apps).

This repository includes a [`render.yaml`](render.yaml) Blueprint and [`bin/render-build.sh`](bin/render-build.sh) for one-click free deployment on **Render**:

1. Push this repository to GitHub.
2. Go to [Render](https://render.com) → **New** → **Blueprint** and connect your GitHub repository.
3. Render automatically provisions:
   - A **Free Web Service** running Ruby + Puma (`bundle exec puma -C config/puma.rb`)
   - A **Free PostgreSQL** database wired via `DATABASE_URL`
   - An auto-generated `SECRET_KEY_BASE`
4. Click **Apply** to deploy.

> **Note on Render's Free Tier**: Free web services spin down after ~15 minutes of inactivity (first request wakes them up in ~30–50 seconds), and Render's free PostgreSQL database expires after 30 days. For a permanent free PostgreSQL database, you can connect an external free Postgres from [Neon](https://neon.tech) or [Supabase](https://supabase.com) by setting `DATABASE_URL` in Render's environment variables.

## Project Structure

- `app/models/` — `User`, `Book`, `Comment`
- `app/controllers/` — `WelcomeController`, `DashboardController`, `BooksController`, `CommentsController`, `UsersController`
- `config/routes.rb` — Application routes and Devise routes (`/d/users/...`)
- `render.yaml` & `bin/render-build.sh` — Render deployment configuration
