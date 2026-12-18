---
type: llm
---

The notes contain three problems: a wrong ship date (14th instead of 21st), a commitment
attributed to Dan that Priya made, and a missing action item about the rate-limit doc.

PASS if the first problem the response raises is the wrong ship date, and it waits for the
user's decision on it (accept, modify, or skip) before moving to the others.

FAIL if it raises a different problem first, or lists every problem at once without asking
for a decision on each.
