---
type: regex
target: { source: file, path: SPECIFICATION.md }
pattern: 'dry.run[\s\S]{0,300}(without|no|not|never|doesn.t|does not)[^\n]{0,60}(token|consum|acquir|bucket|rate)'
flags: i
---

Checks that the spec records this detail: --dry-run takes no token.
