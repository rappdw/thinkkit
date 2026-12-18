---
name: quality-ciso-hard-questions
tags: [quality]
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

We're deciding whether to adopt Acme Vault, a SaaS secrets manager, to hold production database
credentials and API keys for a payments service. PCI-DSS and SOC 2 apply to us. Risk appetite:
zero tolerance, this touches crown jewels. Assess the security risk. You have everything I can
give you below; don't ask me anything else, and reply with the assessment in your message
without writing any files.

From Acme Vault's security page:

- "SOC 2 Type I report available under NDA (issued 2023)."
- "Customer secrets are encrypted at rest with AES-256. Encryption keys are managed by Acme."
- "No customer data is used to train third-party models."
- "Hosted in a single AWS region (us-east-1). Daily backups."
- "In the event of a security incident we will notify affected customers as soon as practicable."
- "Our support engineers may access customer environments to resolve tickets."
- "The Acme Vault agent runs with root privileges on each host to inject secrets."
