## Context

The current Rails app successfully ports the employer-facing MVP routes and boots cleanly under `bin/dev`, but the broader portfolio is still truncated relative to the legacy source repo. The next useful increment is not to restore every historical surface blindly; it is to port the subset of secondary routes that already have trustworthy local content and can live inside the existing YAML-first editorial model.

The main constraint is data provenance. `talks`, `media`, and similar sections were wired to Convex and currently have empty fallback arrays in the legacy codebase, so recreating them now would either produce empty pages or force an integration detour. By contrast, `terminal`, `academia`, `likes`, and `gifts` can be represented locally with file-backed content and do not require new infrastructure.

## Goals / Non-Goals

**Goals:**
- Keep the Rails build self-contained and runnable with the existing file-backed content strategy.
- Add a real `/terminal` route with lightweight command interactions that work without a backend service.
- Add `/academia`, `/likes`, and `/gifts` as rendered secondary routes backed by normalized YAML content.
- Preserve the current primary employer navigation while still making the secondary routes discoverable.

**Non-Goals:**
- Reintroducing Convex, Sanity Studio embedding, or any live editorial dependency.
- Porting `talks`, `media`, `gallery`, `labs`, or other legacy surfaces that do not yet have strong local source content.
- Replacing the current ERB host with the previously planned Rails + Inertia + Solid stack in this change.

## Decisions

### Use new YAML content files instead of reaching back into the old repo at runtime
The Rails app already uses `config/content` as its editorial source of truth. Extending that pattern keeps the build deterministic and makes the new routes editable in one place.

Alternative considered:
- Read directly from `~/Desktop/portfolio-forever` on each request. Rejected because it would make the new build depend on an external repo path and blur source-of-truth boundaries.

### Split the work into one interactive route and three static editorial routes
`/terminal` has distinct interaction behavior and needs a small client-side controller. `/academia`, `/likes`, and `/gifts` are content-forward pages and fit the current server-rendered pattern.

Alternative considered:
- Treat every route as a generic static page. Rejected because it would turn `/terminal` into a dead shell instead of a meaningful route.

### Keep secondary routes out of the primary rail navigation
The current left-rail is intentionally focused on employer decision routes. Secondary surfaces should be reachable from the home/admin/footer context and direct URLs, not promoted to the same priority as `/works` or `/cv`.

Alternative considered:
- Add every new route to the primary nav. Rejected because it weakens the current hierarchy and makes the public shell noisier.

### Implement terminal commands in Stimulus with local route/content context
The existing app already ships Stimulus. A single controller can manage command input, history, and a small registry of safe commands such as `help`, `ls`, `open`, `works`, `cv`, `blog`, `academia`, `likes`, `gifts`, `whoami`, `pwd`, and `clear`.

Alternative considered:
- Server-posted terminal commands or a heavier frontend framework. Rejected because the command set is small and local interaction is enough.

## Risks / Trade-offs

- [Terminal route drifts into novelty] → Keep commands focused on navigation and profile/work context, not gimmick animations or fake system behavior.
- [Secondary routes dilute employer focus] → Keep them out of the primary nav and treat them as optional supporting surfaces.
- [New content files diverge from legacy source material] → Normalize from the existing source repo once and document them as Rails-owned file-backed copies.
- [CSS growth makes the shell inconsistent] → Reuse current panel/grid patterns and add only route-specific styles where necessary.
