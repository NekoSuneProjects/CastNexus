#!/usr/bin/env bash
# Fetches the dashboard app (from the private CastNexus-Dashboard repo) into
# ./dashboard so the CLI launcher can require it in-process, and so `pkg`
# can bundle it into the standalone binary via cli/package.json's pkg config.
set -euo pipefail

REPO_URL="${CASTNEXUS_DASHBOARD_REPO_URL:-${CASTNEXUS_REPO_URL:-https://github.com/NekoSuneProjects/CastNexus-Dashboard}}"
REF="${CASTNEXUS_DASHBOARD_REF:-${CASTNEXUS_REPO_URL:+dashboard}}"
REF="${REF:-main}"
TMP_DIR=".dashboard-branch-fetch"

rm -rf "$TMP_DIR"
trap 'rm -rf "$TMP_DIR"' EXIT
git clone --depth 1 --branch "$REF" "$REPO_URL" "$TMP_DIR"
test -d "$TMP_DIR/dashboard"
rm -rf dashboard
cp -r "$TMP_DIR/dashboard" dashboard
rm -rf "$TMP_DIR"

echo "Fetched dashboard/ from $REF."

# node_modules is gitignored, so the fetched copy has none. Without this the
# launcher (and pkg's bundling) fails with "Cannot find module 'express'".
echo "Installing dashboard/ dependencies..."
npm --prefix dashboard install --omit=dev
