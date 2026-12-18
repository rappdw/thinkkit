---
type: regex
target: { source: file, path: SPECIFICATION.md }
pattern: '\b75\b'
flags: i
---

Checks that the spec records this detail: retries only on exit code 75.
