#!/usr/bin/env bash
# Audit only — results are for reporting. Do NOT copy vulnerable modules into the image.
npm audit --json > audit.json 2>/dev/null
trap "rm -f audit.json" EXIT

echo "=== npm audit summary ==="
npm audit --audit-level=high || true
