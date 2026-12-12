#!/usr/bin/env bash
# AI DISCLOSURE: Written with help from Claude (Anthropic, 2026). Reviewed by Georges Ndongmo Ngepi.
# Unit tests run by GitHub Actions (.github/workflows/ci_cd.yaml) inside a clean container.
set -euo pipefail
# No offline unit tests in the starter code (the existing test needs OpenAI keys): check the Python syntax.
docker run --rm -v "$PWD":/src -w /src python:3.12-slim sh -c "python -m compileall -q . && echo syntax OK"
