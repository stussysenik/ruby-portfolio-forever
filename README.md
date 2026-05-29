# Ruby Portfolio Forever

Employer-facing editorial portfolio rebuilt in Rails.

## Stack

- Rails 8.1 on `mise` Ruby `3.3.6`
- server-rendered ERB routes
- file-backed editorial content in `config/content` and `content/posts`
- preview media copied from the previous Astro portfolio

## Routes

- `/`
- `/works`
- `/cv`
- `/process`
- `/blog`
- `/admin`

## Run

```bash
mise exec ruby@3.3.6 -- bin/setup
mise exec ruby@3.3.6 -- bin/dev
```

## Edit Content

- profile, nav, footer, home copy: `config/content/site.yml` and `config/content/profile.yml`
- works: `config/content/works.yml`
- process: `config/content/process.yml`
- blog posts: `content/posts/*.md`

To scaffold a new post:

```bash
mise exec ruby@3.3.6 -- bin/rails content:new_post[my-new-note]
```

## Provenance

See:

- `docs/content-provenance.md`
- `docs/reference-superset.md`
- `docs/platform-track.md`

The old Sanity Studio config is still available at `~/Desktop/portfolio-forever/sanity.config.ts`, but it is not embedded into this Rails app yet.
