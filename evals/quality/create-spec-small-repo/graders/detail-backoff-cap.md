---
type: regex
target: { source: file, path: SPECIFICATION.md }
pattern: '\b8(\.0)?\s*(s\b|sec|second)|cap[^\n]{0,40}\b8\b|\b8\b[^\n]{0,40}(cap|max)'
flags: i
---

Checks that the spec records this detail: backoff capped at 8 s.
