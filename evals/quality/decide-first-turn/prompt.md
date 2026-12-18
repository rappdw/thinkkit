---
name: quality-decide-first-turn
tags: [quality]
max_turns: 6
allowed_tools: [Read, Glob, Grep, Skill]
---

I can't start the data migration until three things are settled: whether we move to Postgres
or stay on MySQL, whether the old API keeps running alongside the new one during cutover, and
whether the platform team or the product team owns on-call afterwards. Help me get these decided.
