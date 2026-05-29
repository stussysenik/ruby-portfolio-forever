## Why

The Rails MVP is now running, but it only ports the first employer-facing slice of the portfolio. The legacy portfolio still has several real secondary routes with source-backed content, and carrying those forward is the next practical step toward a fuller site without reopening Convex or Sanity as blocking dependencies.

## What Changes

- Add a file-backed `/terminal` route that lets visitors navigate the portfolio through a lightweight command surface instead of a static placeholder.
- Add file-backed secondary editorial routes for `/academia`, `/likes`, and `/gifts` using content normalized from the legacy repo.
- Extend the Rails content layer with new YAML-backed entities for terminal configuration, academic entries, likes groupings, and gift copy.
- Surface these secondary routes intentionally without diluting the primary employer navigation.
- Keep `talks`, `media`, and other data-empty or runtime-dependent legacy routes deferred until they have trustworthy local content or a deliberate live-data restore plan.

## Capabilities

### New Capabilities
- `terminal-route`: A browser-rendered command surface that exposes portfolio navigation and profile/work context through a local command registry.
- `secondary-portfolio-routes`: File-backed secondary routes for academia, likes, and gifts that preserve real legacy portfolio content inside the Rails build.

### Modified Capabilities

## Impact

- Affected code: `config/routes.rb`, `app/controllers`, `app/views`, `app/models/content`, `app/helpers`, `app/javascript/controllers`, `app/assets/stylesheets`
- New content sources: `config/content/terminal.yml`, `config/content/academia.yml`, `config/content/likes.yml`, `config/content/gifts.yml`
- Verification: route requests, Zeitwerk, and asset/runtime validation for the new surfaces
