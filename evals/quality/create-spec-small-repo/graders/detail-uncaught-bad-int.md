---
type: regex
target: { source: file, path: SPECIFICATION.md }
pattern: '(ValueError|non.?integer|not an integer|not a valid int|invalid int|traceback|uncaught|unhandled)'
flags: i
---

Checks that the spec records this detail: a non-integer RATEKIT_BURST is not handled.
