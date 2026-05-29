## 1. Works Inventory

- [x] 1.1 Recover the missing source-backed public works from the legacy portfolio files and add them to `config/content/works.yml`
- [x] 1.2 Confirm the restored works point at the correct local preview assets and public URLs

## 2. Works Surface

- [x] 2.1 Update the works controller/view so the route surfaces the full restored proof inventory
- [x] 2.2 Add colorful live-embedded work sections with safe fallbacks for non-embeddable works
- [x] 2.3 Verify the works count and presentation copy reflect the restored inventory

## 3. Admin Finish

- [x] 3.1 Expand `/admin` into a finished file-first editorial dashboard with route, content, and works inventory visibility
- [x] 3.2 Make the Sanity decision explicit on `/admin`: documented external lane, not an unfinished embedded surface

## 4. Verification

- [x] 4.1 Run build/runtime checks after the works and admin updates
- [x] 4.2 Verify `/works`, `/admin`, and every `/works/:slug` route for the restored inventory return `200`
