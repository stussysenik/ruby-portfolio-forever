# Ruby Portfolio Forever

Minimal Rails 8 portfolio/blog with a public blog surface and a lightweight Solid-powered admin for post management.

![Release screenshot](docs/screenshots/release-v0.1.0-home.png)

## Release Snapshot

- Repository: `https://github.com/stussysenik/ruby-portfolio-forever`
- Release tag: `v0.1.0`
- Date: `2026-04-23`
- Public routes: `/`, `/blog/:id`
- Admin routes: `/admin/posts`, `/admin/posts/new`, `/admin/posts/:id/edit`
- Stack: Rails 8.1, SQLite, Propshaft, Tailwind 4, SolidJS, Docker

The current release screenshot shows the app with a single published `Hello World` post. A fresh environment can recreate that state by running `bin/rails db:seed`.

## Local Development

Requirements:

- Ruby `4.0.1`
- Node `23.8.0`
- Bundler `4.x`
- npm `10+`

Setup:

```bash
bundle install
npm ci
bin/rails db:prepare
bin/rails db:seed
```

Run the app:

```bash
bin/dev
```

Validation commands:

```bash
bin/rails test
bundle exec rubocop
npm run build
npm run build:css
```

## Deployment

Railway is the recommended path for this repo.

Why this repo fits Railway:

- Railway will use the root `Dockerfile` automatically.
- `railway.toml` pins the service to the Dockerfile builder and configures the `/up` healthcheck.
- The app already ships with a production container path and uses `PORT`, which Railway injects at runtime.

Deploy steps:

1. Create a new Railway service from the GitHub repo `stussysenik/ruby-portfolio-forever`.
2. Add `RAILS_MASTER_KEY` from `config/master.key` as a Railway variable.
3. Attach a Railway Volume at `/rails/storage`.
4. Deploy the service and generate a public domain.
5. After the first boot, run `bin/rails db:seed` once if you want the documented starter content.

Notes:

- Production data lives in `storage/production.sqlite3` plus the Solid Cache, Queue, and Cable SQLite files in the same `storage/` directory, so the mounted volume is required if you want data to survive redeploys.
- Vercel is not a good primary target for this app because this is a long-running Rails server, not a static or edge-first frontend.
- Fly.io is possible, but nothing in the repo is Fly-specific today. Railway needs the fewest changes from the current codebase.
