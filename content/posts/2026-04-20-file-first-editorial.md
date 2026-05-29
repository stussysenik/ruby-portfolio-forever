---
title: File-first editorial before CMS theater
slug: file-first-editorial
published_at: 2026-04-20
excerpt: File-backed YAML and markdown are enough to make the portfolio editable today, which is more valuable than stalling the submission on an unfinished admin stack.
source_documents:
  - openspec proposal
  - openspec design
---
The portfolio needed a content workflow that was easy to trust immediately.

That does not automatically mean embed a CMS first.

For the first public pass the lower-risk move is simpler:

- keep profile, works, process, and shell copy in plain YAML,
- keep blog notes in markdown files,
- preserve the older Sanity setup as a later integration path instead of pretending it already belongs inside the Rails app.

This is the version you can submit with. It is editable, it is traceable, and it avoids the common failure mode where the admin story becomes more finished than the portfolio itself.
