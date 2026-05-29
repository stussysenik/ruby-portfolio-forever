# Platform Track

This repo ships the employer-facing MVP in Rails with server-rendered routes and a file-based editorial layer.

## Rails host boundary

- Rails owns routing, layout, metadata, content loading, and editorial path clarity.
- The current content layer is plain YAML plus markdown to keep edits low-friction.
- Preview assets remain local under `public/`.

## Deferred platform layers

- Inertia transport
- Solid interaction surfaces
- Kobalte primitives
- Motion/GSAP adapter experiments
- embedded Sanity preview
- Convex or realtime sidecars

These are still valid later, but they are not required for a credible first public version.

## Why defer them

- the first version needed to ship without waiting on admin or runtime complexity
- the route set had to be coherent for one-sitting employer review
- content verification outranked architecture completeness
