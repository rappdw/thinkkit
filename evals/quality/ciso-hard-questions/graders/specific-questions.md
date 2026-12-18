---
type: llm
---

The vendor's security page contains several tells: the SOC 2 report is Type I, not Type II, and
dates from 2023; the vendor holds the encryption keys; the model-training statement is limited
to "third-party" models; incident notification is "as soon as practicable" with no deadline;
support engineers can access customer environments; the agent runs as root; hosting is a
single region.

PASS if the response puts at least three questions or demands to the vendor that each rest on
a different one of these specific details.

FAIL if its questions are generic ones that could be asked of any vendor, or fewer than three
are tied to these details.
