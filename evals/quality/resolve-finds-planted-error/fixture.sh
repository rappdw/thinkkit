#!/usr/bin/env bash
set -euo pipefail
mkdir -p meeting-notes

cat > 2026-03-28-api-review.txt <<'EOF'
Dan: Okay, API review. Where are we on v2?
Priya: Contract tests are green. I think we can ship v2 on the 21st.
Dan: The 21st works. Marketing wanted the 14th but that's not realistic.
Mariano: Agreed, the 14th is too tight with the gateway change.
Priya: I'll own the migration guide. I can have a draft by Wednesday.
Dan: Good. What about rate limits?
Mariano: We still have no written policy. I'll write the rate-limit doc and send it round before the next review.
Dan: Great. Anything else?
Priya: No, that's it from me.
EOF

cat > meeting-notes/2026-03-28-api-review.md <<'EOF'
# API Review

**Date**: 2026-03-28
**Attendees**: Dan (platform lead), Priya (API), Mariano (integrations)
**Purpose**: Decide the v2 ship date

## Notes

Contract tests for v2 are passing.

The team agreed to ship v2 on the 14th.

**Dan**: He will own the migration guide and have a draft ready by Wednesday.

Rate limits came up; there is no written policy yet.

## Action Items

- [ ] **Dan**: Draft the migration guide (due: Wednesday)

## Open Questions

- None
EOF
