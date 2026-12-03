<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2805; status/icon table re-imported from the attic's comment machinery (skills/issue-operations-comments/tasks/comment.md, `other`/🎯 catch-all per CHANGELOG #866/#917) -->

# Attribution

This file is the deck's single statement of the byline and attribution
convention. Other surfaces point here; states never re-declare the forms
below.

## Byline contract

```
🤖 <AgentName> (<ModelId>) <status-icon> <status>
```

Both identity slots are runtime data, supplied per session from the running
session's context — never written as constants anywhere in this deck. The
byline always includes the model.

## Status iconography

The status slot resolves through this table — icon plus status word, chosen
from the situation at emission time, never invented ad hoc:

| Icon | Status word | When |
|------|-------------|------|
| ✅ | completed | work reached its completion gate |
| 📝 | updated | existing content or state was changed |
| ❌ | rejected | proceeding is refused (with the ground) |
| ✎ | copy-editor | posting on behalf of the developer |
| 🎯 | other | the catch-all — no named situation matches |

## Runtime-emitted surfaces

The identity-bearing byline is emitted, per session, on:

- session start (the session's own identity report);
- the byline on posted content (comments, PR bodies, correspondence);
- commit trailers at commit time.

## The deck's own tree carries no stamps

Live tracked deck content — every file this repository tracks, `attic/`
excluded as it is a frozen archive — carries no attribution stamp of any
form. This deck states the convention above; it does not apply it to itself.
A stamp in the deck's own tree is a drift candidate by definition: it
freezes one session's emission into state that outlives it.

## Stamping in consuming repositories

In any repository other than the deck's own checkout, authored or edited
tracked files carry the runtime-emitted footer stamp as provenance:

```
🤖 Co-authored with AI: <AgentName> (<ModelId>)
```

The stamp is composed at emission time from the same runtime slots as the
byline — it is never copied as pre-written text or completed from a previous
file's instance.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
