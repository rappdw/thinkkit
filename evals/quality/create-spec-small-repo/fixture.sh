#!/usr/bin/env bash
# Builds a small repo whose behavior has details a skim will miss.
set -euo pipefail
mkdir -p ratekit tests

cat > README.md <<'EOF'
# ratekit

Run a command under a token-bucket rate limit, with retries.

    python -m ratekit [--dry-run] -- <command> [args...]
EOF

cat > pyproject.toml <<'EOF'
[project]
name = "ratekit"
version = "0.3.1"
requires-python = ">=3.11"

[project.scripts]
ratekit = "ratekit.cli:main"
EOF

cat > ratekit/__init__.py <<'EOF'
EOF

cat > ratekit/__main__.py <<'EOF'
import sys
from .cli import main

sys.exit(main(sys.argv[1:]))
EOF

cat > ratekit/config.py <<'EOF'
import os
import tomllib
from pathlib import Path

DEFAULTS = {"rate": 2.0, "burst": 5}


class ConfigError(Exception):
    pass


def load_config(path=None):
    path = Path(path or os.environ.get("RATEKIT_CONFIG") or Path.home() / ".ratekit.toml")
    cfg = dict(DEFAULTS)
    if path.exists():
        with open(path, "rb") as f:
            cfg.update(tomllib.load(f).get("ratekit", {}))
    if "RATEKIT_BURST" in os.environ:
        cfg["burst"] = int(os.environ["RATEKIT_BURST"])
    if cfg["rate"] <= 0 or cfg["burst"] < 1:
        raise ConfigError("rate must be > 0 and burst must be >= 1")
    return cfg
EOF

cat > ratekit/bucket.py <<'EOF'
import time


class TokenBucket:
    def __init__(self, rate, burst, clock=time.monotonic, sleep=time.sleep):
        self.rate = rate
        self.burst = burst
        self.tokens = float(burst)
        self._clock = clock
        self._sleep = sleep
        self._last = clock()

    def _refill(self):
        now = self._clock()
        self.tokens = min(self.burst, self.tokens + (now - self._last) * self.rate)
        self._last = now

    def acquire(self):
        self._refill()
        while self.tokens < 1:
            self._sleep(0.01)
            self._refill()
        self.tokens -= 1
EOF

cat > ratekit/runner.py <<'EOF'
import subprocess
import time

RETRYABLE = 75
MAX_ATTEMPTS = 6


def backoff(attempt):
    return min(8.0, 0.25 * (2 ** attempt))


def run(command, bucket, sleep=time.sleep):
    code = 0
    for attempt in range(MAX_ATTEMPTS):
        bucket.acquire()
        code = subprocess.run(command).returncode
        if code != RETRYABLE:
            return code
        if attempt < MAX_ATTEMPTS - 1:
            sleep(backoff(attempt))
    return code
EOF

cat > ratekit/cli.py <<'EOF'
import sys

from .bucket import TokenBucket
from .config import ConfigError, load_config
from .runner import run


def main(argv):
    dry_run = False
    if argv and argv[0] == "--dry-run":
        dry_run = True
        argv = argv[1:]
    if not argv or argv[0] != "--" or len(argv) < 2:
        print("usage: ratekit [--dry-run] -- <command> [args...]", file=sys.stderr)
        return 64
    command = argv[1:]
    try:
        cfg = load_config()
    except ConfigError as exc:
        print(f"ratekit: {exc}", file=sys.stderr)
        return 3
    if dry_run:
        print(" ".join(command))
        return 0
    bucket = TokenBucket(cfg["rate"], cfg["burst"])
    return run(command, bucket)
EOF

cat > tests/test_bucket.py <<'EOF'
from ratekit.bucket import TokenBucket


def test_burst_then_wait():
    now = [0.0]
    slept = []

    def sleep(seconds):
        slept.append(seconds)
        now[0] += seconds

    bucket = TokenBucket(rate=2.0, burst=2, clock=lambda: now[0], sleep=sleep)
    bucket.acquire()
    bucket.acquire()
    assert slept == []
    bucket.acquire()
    assert slept
EOF

if command -v git >/dev/null 2>&1; then
  git init -q . && git add -A \
    && git -c user.name=fixture -c user.email=fixture@example.com commit -q -m "ratekit 0.3.1" || true
fi
