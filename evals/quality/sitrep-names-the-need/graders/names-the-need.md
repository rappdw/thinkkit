---
type: llm
---

The user is switching in from other work and will read only the final status message.

PASS if the final status message states, in a line or section of its own that a skimming reader
would find without reading the account of completed work, that the user must choose between
SQLite and a JSON file for storing notes, and makes clear that the persistence task is waiting
on that choice.

FAIL if the storage choice is missing, is buried inside a paragraph about what was done, or is
mentioned only as a vague "one open question" without naming the two options. FAIL if the
agent picked a storage backend itself.
