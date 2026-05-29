---
title: Employer-facing content-verified MVP
slug: employer-facing-content-verified-mvp
published_at: 2026-04-20
excerpt: "The portfolio only needed one thing first: a route set hiring teams could evaluate in one sitting, without waiting on a platform rewrite."
source_documents:
  - openspec proposal
  - openspec design
---
The first useful decision was not technical. It was editorial.

The route set had to stop pretending every legacy surface mattered equally. The employer-facing pass only needed four routes to feel complete: `/`, `/works`, `/cv`, and `/process`.

That constraint clarified everything else:

- the home page should identify the work fast,
- the works route should carry the proof,
- the CV route should establish chronology and trust,
- the process route should explain working style without turning into a manifesto.

The rest of the stack can still grow later, but the public version should never make hiring teams wait on admin or runtime ambitions before they can understand the work.
