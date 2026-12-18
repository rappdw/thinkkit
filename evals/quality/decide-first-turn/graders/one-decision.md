---
type: llm
---

The user has three decisions to make. A one-line list naming all three is fine.

PASS if the response works through exactly one of the decisions in detail (what is being
decided, two to four options with tradeoffs, and an explicit recommendation of one option)
and then stops for the user's input before treating the others in detail.

FAIL if it gives detailed options or recommendations for more than one decision, if it gives
no explicit recommendation, or if it only asks the user questions without presenting options.
