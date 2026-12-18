---
type: regex
target: { source: file, path: SPECIFICATION.md }
pattern: 'RATEKIT_BURST[\s\S]{0,400}(overrid|preced|wins|instead of|takes priority|regardless)'
flags: i
---

Checks that the spec records this detail: the env var beats the config file.
