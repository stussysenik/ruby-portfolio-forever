# Ruby Portfolio Forever

Production-ready Rails 8 portfolio for recruiter-facing deployment. Built with refined minimalism inspired by DeepMind and Renaissance Tech aesthetics.

![Release screenshot](docs/screenshots/release-v0.1.0-home.png)

## Table of Contents

- [Purpose](#purpose)
- [Stack](#stack)
- [Public Routes](#public-routes)
- [Admin Routes](#admin-routes)
- [Quick Start](#quick-start)
- [Development](#development)
- [Validation](#validation)
- [Deployment](#deployment)
- [Content](#content)
- [License](#license)

## Purpose

This is a single-purpose portfolio application designed to be sent to recruiters and hiring managers. Every surface is engineered to communicate clarity, taste, and technical depth:

- **Homepage** — Immediate proof of engineering and design sensibility
- **Works** — Live, verifiable project links with context
- **CV** — Structured resume with JSON-LD structured data for SEO
- **Process** — Design methodology that demonstrates rigor
- **Hire** — Direct recruiter landing page with status and contact CTAs
- **Admin** — Full content management system for ongoing updates

The design philosophy follows the Inverse-Law: maximum signal, minimum noise. Dark interface, neon green accent, editorial typography, and obsessive attention to spacing.

## Stack

| Layer       | Technology                                  |
|-------------|---------------------------------------------|
| Runtime     | **Bun** (package management, CSS builds)    |
| Framework   | Rails 8.1 + Ruby 4.0.1                      |
| Database    | SQLite (Solid Cache, Queue, Cable)          |
| Styling     | Tailwind CSS 4 + Vanilla CSS design tokens  |
| Frontend    | SolidJS (optional admin components)         |
| Assets      | Propshaft + esbuild                         |
| Deploy      | Docker + Railway                            |

## Public Routes

| Route       | Description                                             |
|-------------|---------------------------------------------------------|
| `/`         | Homepage — hero, featured works, skills matrix, posts   |
| `/works`    | Project showcase with live links and year grouping      |
| `/cv`       | Structured resume with JSON-LD Schema.org markup        |
| `/process`  | 4-step design methodology                               |
| `/blog`     | Notes & writing                                         |
| `/hire`     | Recruiter landing page — roles, status, contact CTAs    |

## Admin Routes

| Route                | Description                        |
|----------------------|------------------------------------|
| `/admin`             | Dashboard with content stats       |
| `/admin/posts`       | Blog post management               |
| `/admin/works`       | Project management                 |
| `/admin/cv_entries`  | Resume entries (work/edu/awards)   |
| `/admin/skills`      | Skills matrix management           |
| `/admin/profile`     | Personal info editing              |

## Quick Start

Requirements:

- Ruby `4.0.1`
- Bun `1.3+`
- Bundler `4.x`

Setup:

```bash
bundle install
bun install
bin/rails db:prepare
bin/rails db:seed
```

Run the app:

```bash
bun run dev
```

This starts three processes concurrently:
- **web** — Rails server on `http://localhost:3000`
- **js** — esbuild watcher for JavaScript
- **css** — Tailwind CSS watcher for stylesheets

Alternative (requires foreman):

```bash
bin/dev
```

## Development

Individual process commands:

```bash
# Rails server only
bin/rails server

# JavaScript build (watch mode)
bun run build -- --watch

# CSS build (watch mode)
bun run build:css -- --watch

# One-off CSS build
bun run build:css

# One-off JS build
bun run build
```

## Validation

```bash
# Run test suite
bin/rails test

# Run linter
bundle exec rubocop

# Build production assets
bun run build
bun run build:css
```

## Deployment

Railway is the recommended path.

Why Railway:

- Uses the root `Dockerfile` automatically
- `railway.toml` configures the `/up` healthcheck
- Injects `PORT` at runtime
- SQLite persistence via mounted volume

Deploy steps:

1. Create a new Railway service from `stussysenik/ruby-portfolio-forever`
2. Add `RAILS_MASTER_KEY` from `config/master.key` as a Railway variable
3. Attach a Railway Volume at `/rails/storage`
4. Deploy and generate a public domain
5. Run `bin/rails db:seed` once after first boot for starter content

Notes:

- Production data lives in `storage/production.sqlite3` plus Solid Cache, Queue, and Cable SQLite files. The mounted volume is required for data to survive redeploys.
- Vercel is not suitable — this is a long-running Rails server, not a static frontend.
- Fly.io is possible but not pre-configured. Railway needs the fewest changes.

## Content

All portfolio content is database-driven and editable via the admin panel. The seed file includes real data for:

- **Profile**: Stüssy Senik — Design Engineer & Creative Producer
- **Works**: 11 projects spanning creative coding, AR/XR, tools, and personal software
- **CV**: 7 work experiences, 4 education entries, 1 award
- **Skills**: 16 skills across design, technology, and art
- **Posts**: Sample blog post

## License

Private project. All rights reserved.
