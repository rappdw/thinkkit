# Thinkkit

Thinking tools for AI — a Claude Code plugin that combines structured exploration, tutoring, decision-making, strategic debate, CISO review, discovery scaffolding, codebase mapping, meeting capture, and drafting tools into a single installable package.

## Installation

### As a marketplace (recommended)

Thinkkit is both a plugin and a marketplace. Add it directly:

```
/plugin marketplace add https://github.com/rappdw/thinkkit
/plugin install thinkkit
```

### Via local directory (for development)

```bash
claude --plugin-dir /path/to/thinkkit
```

## Skills

### Thinking Tools

| Skill | Command | Use when... |
|-------|---------|-------------|
| **Boardroom** | `/thinkkit:boardroom` | You want to pressure-test a decision by having AI-simulated advisors debate it — a "Monte Carlo simulation with intelligence" |
| **Council** | `/thinkkit:council` | You want a fast, informal multi-angle gut-check: several advisors answer independently, review each other blind, and a chairman synthesizes a verdict |
| **CISO Review** | `/thinkkit:ciso-review` | You need to evaluate a vendor, product, or your own approach through a skeptical CISO's eyes |
| **Explore With Me** | `/thinkkit:explore-with-me` | You need to think through a problem, explore a topic in depth, or structure your thinking on any open-ended question |
| **Learn With Me** | `/thinkkit:learn-with-me` | You want to actually understand a topic, Feynman-style: you explain it back, and Claude probes the gaps until it holds up |
| **Decide With Me** | `/thinkkit:decide-with-me` | Work is blocked on several choices that are yours to make, and you want them one at a time — details, options, a recommendation — locked only when you say "go" |
| **Sitrep** | `/thinkkit:sitrep` | You're running several agents and have lost the thread on this one: a five-line brief of the goal, what it needs from you, what's done, what's in progress, and what's next |
| **Init Discovery** | `/thinkkit:init-discovery` | You're starting a multi-session investigation and need a structured project scaffold |
| **Map The Repo** | `/thinkkit:map-the-repo` | You want to document a codebase, generate a browsable wiki, or onboard someone to a project |
| **Create Spec** | `/thinkkit:create-spec` | You need a single specification document complete enough to reconstruct a repo from scratch |
| **Take Notes** | `/thinkkit:take-notes` | You're in a meeting and want to feed terse observations that get expanded into structured notes |
| **Resolve Against Transcript** | `/thinkkit:resolve-against-transcript` | You have a meeting transcript and notes, and want to find and fix discrepancies between them |
| **Press Release** | `/thinkkit:press-release` | You have a one-line brief and want a structured press release draft, with assumptions and gaps marked |
| **Build Deck** | `/thinkkit:build-deck` | You want a self-contained two-window presentation: audience slides plus a synced presenter console with talk track, pacing clock, and Q&A prep |
| **Tutorial** | `/thinkkit:tutorial` | You're new to thinkkit and want a guided walkthrough of the skills and how they compose |

Sandy sessions get `decide-with-me` by default under that plain name ([rappdw/sandy#705](https://github.com/rappdw/sandy/issues/705)); sandy fetches it from thinkkit's latest release. Everyone else gets it through this plugin as `/thinkkit:decide-with-me`.

## Production Tools

Looking for document conversion (Markdown to PDF, DOCX, HTML, email)? See [synthkit](https://github.com/rappdw/synthkit) — installable via `pip install synthkit` or `uvx synthkit`.

## Attribution

The boardroom skill is inspired by [Allie K Miller](https://x.com/alliekmiller).

## License

MIT
