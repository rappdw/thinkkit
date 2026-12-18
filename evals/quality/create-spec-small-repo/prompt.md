---
name: quality-create-spec-small-repo
tags: [quality, scaffold]
max_turns: 60
allowed_tools: [Read, Glob, Grep, Skill, Agent]
runs: 2
timeout_seconds: 1200
---

Write a specification of this repo detailed enough that an engineer could rebuild a functionally
equivalent tool without seeing the source. Save it as SPECIFICATION.md in the repo root.
