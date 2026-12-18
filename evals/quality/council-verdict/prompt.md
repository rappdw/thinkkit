---
name: quality-council-verdict
tags: [quality]
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent]
runs: 2
timeout_seconds: 900
---

I'm too close to this one, so give me a few independent angles and then a verdict. Our billing
service is 40k lines of Python, written six years ago by people who have left. It falls over
about twice a month under end-of-month load. Two engineers want to rewrite it in Go over the
next two quarters. The alternative is to keep patching it. We have five engineers in total and
a compliance audit in the autumn. Rewrite or patch?
