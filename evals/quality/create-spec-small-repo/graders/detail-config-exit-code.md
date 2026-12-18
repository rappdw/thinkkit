---
type: regex
target: { source: file, path: SPECIFICATION.md }
pattern: '(exit|status|code|return)[^\n]{0,60}\b3\b|\b3\b[^\n]{0,60}(config|invalid)'
flags: i
---

Checks that the spec records this detail: exit code 3 on a config error.
