# Ruby Portfolio Forever

An employer-facing portfolio rendered by Rails straight from YAML and markdown files.

**Reviewed 2026-11-27** · 2026-05-29 → 2026-05-29 · 1 commit

- **What it is** — A Rails 8.1 editorial portfolio with server-rendered ERB routes for work, CV, process, blog and admin.
- **Focus** — Keeping an editorial site editable in plain text without a CMS.
- **Learning outcome** — Add a case study or post by editing a file or running one scaffold task.
- **Innovation** — Content lives in `config/content` YAML and `content/posts/*.md`, so the repository itself is the editorial store and Rails renders it directly.
- **Build** — one-day build, 1 commit

## Screenshots / evidence

![Portfolio home](public/screenshots/home.png)
Home page captured from the Rails portfolio; `works.png` and `cv.png` sit beside it.

## Run

```bash
mise exec ruby@3.3.6 -- bin/setup
mise exec ruby@3.3.6 -- bin/dev
mise exec ruby@3.3.6 -- bin/rails content:new_post[my-new-note]
```

## Details

- Ruby is pinned to 3.3.6 through mise; the stack is Rails 8.1 with server-rendered ERB.
- The old Sanity Studio config remains at `~/Desktop/portfolio-forever/sanity.config.ts` but is not embedded here.
- Provenance and platform notes live in `docs/content-provenance.md`, `docs/reference-superset.md` and `docs/platform-track.md`.
