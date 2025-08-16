#!/usr/bin/env bash
set -euo pipefail

# Script to create a React Native example project under the repository root at RNGodotExample
# Usage:
#   scripts/create_example_project.sh [AppName]
#
# Optional environment variables:
#   APP_NAME    -> app name (default: RNGodotExampleApp)
#   EXAMPLE_DIR -> destination path (default: <repo root>/RNGodotExample)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

# Allow passing APP_NAME as the first argument or via environment variable, with a sensible default
APP_NAME="${1:-${APP_NAME:-RNGodotExampleApp}}"
EXAMPLE_DIR="${EXAMPLE_DIR:-${PROJECT_ROOT}/RNGodotExample}"

# Dependency checks
if ! command -v node >/dev/null 2>&1; then
  echo "Error: Node.js is not installed or not in PATH." >&2
  exit 1
fi

if ! command -v npx >/dev/null 2>&1; then
  echo "Error: npx is not available. Make sure Node.js is installed." >&2
  exit 1
fi

# Validate destination directory
if [[ -e "${EXAMPLE_DIR}" ]] && [[ -n "$(ls -A "${EXAMPLE_DIR}" 2>/dev/null || true)" ]]; then
  echo "Error: Directory ${EXAMPLE_DIR} already exists and is not empty." >&2
  echo "Remove its contents or set EXAMPLE_DIR to a different location and run again." >&2
  exit 1
fi

mkdir -p "${EXAMPLE_DIR}"

echo "Creating React Native project '${APP_NAME}' at:"
echo "  ${EXAMPLE_DIR}"

set -x
npx @react-native-community/cli@latest init "${APP_NAME}" --directory "${EXAMPLE_DIR}"
set +x

echo
echo "Project created successfully."
echo "Next steps:"
echo "  cd \"${EXAMPLE_DIR}\""
echo "  npm run android   # or: npm run ios (if you're on macOS with Xcode)"
