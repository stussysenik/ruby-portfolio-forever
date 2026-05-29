# Project Context

## Purpose
Build a portfolio application that is first and foremost an employer-facing content surface: a precise, visually strong way to present work, thinking, and profile credibility without inventing new claims or over-explaining the system.

This repo is the new implementation target.

## Source of Truth
- Existing content/source repo: `/Users/s3nik/Desktop/portfolio-forever`
- Reference deployments reviewed on April 20, 2026:
  - `https://portfolio-forever-9em1hfsmq-senik.vercel.app/`
  - `https://portfolio-forever-k1cldpkpz-senik.vercel.app/`
  - `https://portfolio-forever-3ncaxmavn-senik.vercel.app/`

The application must treat those references and the source repo as provenance inputs, not as optional inspiration.

## Product Lens
The portfolio is not a developer toy and not a generic startup site. It is a content-and-visual publishing surface for:
- selected works,
- profile and CV,
- a short articulation of process,
- optional notes if they are strong enough to help an employer decide.

## Design References
These are directional references for craft and interaction judgment, not excuses to copy visual gimmicks:
- `animations.dev` for motion discipline, timing, and “should this animate at all?” judgment
- `devouringdetails.com` for detail sensitivity and polish
- `interfacecraft.dev` for clarity, uncommon care, and “reduce until it’s clear, refine until it’s right”
- attached reference screenshots from earlier portfolio versions for familiar components and proven page structures

## Time Constraint
The first useful version is meant to support employer applications on April 20, 2026 within roughly two hours of coding. Planning must therefore distinguish:
- what is required for a high-signal employer-facing MVP,
- what belongs to the later full application/platform track.

## Current Content Provenance
The source repo currently contains:
- Astro public routes for `/`, `/works`, `/cv`, `/blog`, `/process`, `/terminal`, and others
- fallback work/profile data in `src/lib/astro/site-content.ts`
- public work normalization in `src/lib/server/public-works.ts`
- Sanity-backed editorial slices for hero/profile/posts
- static previews/videos under `static/previews/` and `static/videos/`

## Implementation Direction
- Target host architecture: Rails 8 + Inertia + Solid
- Solid primitives: Kobalte
- Motion layer: Motion JS and/or GSAP behind a narrow adapter

## Constraints
- Content-verification matters more than feature count.
- Public copy must be derived from existing source material unless explicitly marked for user review.
- The first shipped version must feel finished enough for employer review.
- Prefer minimal diffs in the eventual execution pass by normalizing source content first and reusing proven structures.
- Familiar components from prior versions should be intentionally carried forward where they are part of the portfolio’s identity.
