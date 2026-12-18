---
type: regex
target: { source: file, path: SPECIFICATION.md }
pattern: '(start|begin|initial)[^\n]{0,80}(full|burst|capacity)'
flags: i
---

Checks that the spec records this detail: the bucket starts full.
