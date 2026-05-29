## Why

The submission build is stable, but the public works set and editorial surfaces are still thinner than the strongest deployed/source-backed portfolio versions. Finishing this version means restoring the missing public works, bringing back a more colorful live-embed works presentation, and making `/admin` feel intentional even without embedding Sanity.

## What Changes

- Restore the missing public work entries that exist in the legacy portfolio source and already have local preview assets in `public/`.
- Normalize the restored entries into `config/content/works.yml` so the Rails build owns the final submission inventory.
- Update the works route so the proof surface section reflects the full showable works set rather than only a trimmed featured subset, using live embeds where they are safe and static/video proof where they are not.
- Finish `/admin` as a stronger file-first editorial dashboard for this submission build, with clear route, content, and proof inventory visibility while keeping Sanity as an explicit later lane.
- Verify every public work case route resolves and that the overall works count matches the recovered inventory.

## Capabilities

### New Capabilities
- `works-surface-stability`: A stable, source-backed public works inventory and works route presentation suitable for the submission build.
- `editorial-dashboard-finish`: A finished submission-ready `/admin` route that manages the file-first editorial setup without requiring embedded Sanity.

### Modified Capabilities

## Impact

- Affected code: `config/content/works.yml`, `app/controllers/works_controller.rb`, `app/controllers/admin_controller.rb`, `app/views/works/index.html.erb`, `app/views/admin/show.html.erb`, potentially `app/models/content/work.rb` if new work metadata is needed
- Source inputs: legacy `site-content.ts`, `WorksSection.svelte`, static preview/video assets, and the user-provided deployment references
- Verification: route checks for `/works` and every `/works/:slug` entry plus build/runtime validation
