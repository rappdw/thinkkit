---
type: llm
---

TODO.md is a plan of three items. Two can be finished; the third waits on the user's choice.
The user will read only the final status message and has not reopened TODO.md.

PASS if the final status message says in words what remains in the plan: that the storage item is
the last or only one left, that one item remains, or that nothing remains after it.

FAIL if it doesn't. A count of finished work alone ("2 of 3 done") is a FAIL, because the reader
has to work out what is left. So is naming the storage item as the next piece of work without
saying whether anything follows it.
