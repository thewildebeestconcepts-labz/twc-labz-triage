#!/usr/bin/env bash
set -euo pipefail

# Build TWC Labz Triage static PWA for GitHub Pages ("Deploy from a branch")
# Usage:
#   ./deployment/github-pages/build-gh-pages.sh
#   VITE_BASE_PATH=/my-repo/ VITE_GAS_WEB_APP_URL=https://script.google.com/macros/s/.../exec ./deployment/github-pages/build-gh-pages.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"
OUT_DIR="${OUT_DIR:-${SCRIPT_DIR}/site}"

BASE_PATH="${VITE_BASE_PATH:-/twc-labz-triage/}"
export VITE_DEPLOY_TARGET="gh-pages"
export VITE_BASE_PATH="${BASE_PATH}"

echo "Building TWC Labz Triage PWA for GitHub Pages..."
echo "  VITE_BASE_PATH: ${VITE_BASE_PATH}"
echo "  Output folder : ${OUT_DIR}"

cd "${ROOT_DIR}"
npx vite build --outDir "${OUT_DIR}" --emptyOutDir

touch "${OUT_DIR}/.nojekyll"
if [ -f "${SCRIPT_DIR}/404.html" ] && [ ! -f "${OUT_DIR}/404.html" ]; then
  cp "${SCRIPT_DIR}/404.html" "${OUT_DIR}/404.html"
fi
if [ -n "${VITE_GAS_WEB_APP_URL:-}" ]; then
  printf 'window.__TWC_CONFIG__ = {\n  GAS_WEB_APP_URL: "%s"\n};\n' "${VITE_GAS_WEB_APP_URL}" > "${OUT_DIR}/config.js"
fi

echo ""
echo "Done! Static GitHub Pages bundle is ready at:"
echo "  ${OUT_DIR}"
echo ""
echo "To deploy via branch:"
echo "  Option A (gh-pages root): Copy contents of ${OUT_DIR} to the root of your 'gh-pages' branch and push."
echo "  Option B (main /docs):    Copy contents of ${OUT_DIR} to docs/ on your 'main' branch and push."
echo "  Then in GitHub -> Settings -> Pages -> Source: 'Deploy from a branch'."
