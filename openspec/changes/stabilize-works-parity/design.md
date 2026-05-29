## Context

The current Rails portfolio already boots cleanly and serves the main employer-facing routes, but the works layer was normalized from an incomplete subset and `/admin` still reads like a placeholder explanation. Local assets reveal at least three missing public works (`bboy-filter`, `dvd-corner`, and `wavelength-radio`), and the legacy works implementation also confirms those entries were part of the static fallback set that powered prior deployments. Header checks against the public work URLs also show that most of them can be framed safely, so the works route can recover a live-embed feeling without adding a new runtime dependency.

## Goals / Non-Goals

**Goals:**
- Restore the full public works set that is traceable to the legacy portfolio source and local assets.
- Keep the Rails works content file as the final source of truth for this submission build.
- Make the works route visibly reflect the restored inventory instead of hiding most proof surfaces behind a short featured list.
- Reintroduce a colorful, live-embed-forward works presentation where framing is safe.
- Turn `/admin` into a finished file-first dashboard rather than a placeholder note.
- Verify that every restored work resolves through the Rails route layer.

**Non-Goals:**
- Reintroducing Convex-backed dynamic works loading.
- Embedding Sanity Studio inside the Rails app for this submission pass.
- Expanding the content model beyond what is needed to restore the current submission version.

## Decisions

### Restore only the traceable missing works
The missing entries will be taken from the legacy source files and matched against local preview assets before being added to `works.yml`.

Alternative considered:
- Invent new entries from orphaned assets. Rejected because the portfolio change history explicitly forbids claim invention.

### Treat `curate-your-own-network` as the current successor to BYOA
The old static works fallbacks include `BYOA — Build Your Own Algorithm`, but the current Rails content already carries the evolved `curate-your-own-network` entry for the same project family. Keeping the current named/versioned entry avoids duplicating one project under two titles.

Alternative considered:
- Add BYOA as a separate twelfth work. Rejected because it would likely duplicate the same work lineage and weaken the final submission set.

### Show all proof-ready works on the works route
The works index already lists every entry in the ledger. The proof surface section will be widened to use the full works collection so the page better matches the “all works are showing” requirement.

Alternative considered:
- Keep proof surfaces limited to featured works. Rejected because it hides restored content immediately after restoring it.

### Use progressive proof rendering for works
When a work is known to be frame-safe, the works route can render a live iframe surface. When a work is not safely embeddable or is better represented by a video/static asset, the route will fall back to preview media.

Alternative considered:
- Use iframes for every work. Rejected because at least one public URL currently responds with `X-Frame-Options: DENY`, so a blanket embed strategy would create broken cards.

### Finish `/admin` without embedding Sanity
For this submission build, `/admin` will become the authoritative editorial dashboard for the file-first Rails app, with route links, content file pointers, work inventory, and verification surfaces. Sanity remains a clearly documented external lane rather than an unfinished embedded promise.

Alternative considered:
- Attempt to wire embedded Sanity preview now. Rejected because it adds integration risk late in the submission pass without being necessary to ship the employer-facing version.

## Risks / Trade-offs

- [A restored work may have weaker copy than the others] → Derive copy from existing source phrases and keep additions minimal.
- [The proof grid grows too long] → Keep the ledger as the primary scan surface and use the proof grid as a secondary visual layer, not the only navigation mechanism.
- [A restored work could point to a dead external link] → Preserve the original public URL for parity, but verify the Rails case route works regardless of external site availability.
- [An embedded work may fail in-browser despite permissive headers] → Keep overlay links and preview-media fallbacks so each card still works as proof even if embedding degrades.
