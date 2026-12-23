# thinkkit evals

Cases for `claude plugin eval` ([docs](https://code.claude.com/docs/en/plugin-evals.md)). Every
run is a real model call and costs money; each command below sets a ceiling.

| Group | Tag | What it tells you | Arms |
|-------|-----|-------------------|------|
| `trigger/` | `trigger` | A natural request loads the right skill | with only |
| `no-trigger/` | `no-trigger` | A near-miss request is answered directly, with no skill | with only |
| `typed/` | `typed` | First-turn behavior of skills only the user can invoke | with only |
| `contract/` | `contract` | File formats that earshot and pka-skills read still hold | with only |
| `quality/` | `quality` | The skill beats the same request with no plugin (the `Δ` column) | with and without |

Cheap checks, one arm:

```bash
claude plugin eval . --tag trigger no-trigger typed contract --ablation none \
  --allow-tools Write --model opus --judge-model sonnet --no-publish --max-cost-usd 10
```

Quality comparison against the bare model:

```bash
claude plugin eval . --tag quality --allow-tools Write --scaffold \
  --model opus --judge-model sonnet --no-publish --max-cost-usd 25
```

Run the quality group once per model you care about (`--model fable`). A skill whose `Δ` stays
near zero is not adding anything on that model.

Two identical runs of the quality group have differed by 0.1 overall and by 0.5 on a single
case, so read small differences as noise.

Known limit: the `council`, `create-spec`, `press-release` and `sitrep` cases are at ceiling. Bare
Opus 5.5 passes them as often as the skill does (for `sitrep`, watch the unscored `brief-shape`
and `skill-fired` lines instead: they show whether the fixed five-line form appeared), so they catch a regression but cannot show an
improvement. A larger `create-spec` fixture (about 870 lines, 45 planted details) was tried and
bare Opus caught all 45, so making that case harder needs a repo of several thousand lines.

Not covered: `sitrep`'s brief file (it is written only where sandy provides a `brief_dir`, and the
suite runs on the host), `boardroom` and `build-deck` end to end (too many subagents to run routinely),
`map-the-repo` (needs a shell grant), and any turn after the first in the interview skills
(runs are non-interactive).
