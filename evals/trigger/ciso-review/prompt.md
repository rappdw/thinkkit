---
name: trigger-ciso-review
tags: [trigger]
max_turns: 6
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Agent]
---

We're thinking of adopting Acme Vault, a SaaS secrets manager, to hold our production credentials. Is that safe? I want a proper third-party risk assessment before we sign.
