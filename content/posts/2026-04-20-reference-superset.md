---
title: Building a superset instead of a downgrade
slug: reference-superset
published_at: 2026-04-20
excerpt: The rebuild should borrow the strongest parts of the old references explicitly instead of flattening everything into one generic clean portfolio pattern.
source_documents:
  - openspec design
  - openspec decision log
---
The three reference deployments already made the tradeoffs clear.

Reference B had the strongest desktop shell. Reference A stayed cleaner on mobile. Reference C was best at showing the work actually running.

So the right move was not to choose one reference and imitate it completely. It was to be specific about where each reference won.

For this Rails pass that means:

- a left-rail desktop shell for orientation,
- a simpler mobile top shell for speed,
- a works route that stays index-first,
- preview media used selectively where it sharpens the proof.

That keeps the recognizable portfolio elements intact while still making the rebuild feel intentional rather than nostalgic.
