#!/usr/bin/env bash
set -euo pipefail
project="$(cd "$(dirname "$0")/.." && pwd -P)"
scratch="$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/contract-test.XXXXXX")"
trap 'rm -rf -- "$scratch"' EXIT
tar -C "$project" --exclude=.git --exclude=node_modules --exclude=build -cf - . | tar -C "$scratch" -xf -
ln -s "$project/node_modules" "$scratch/node_modules"
cd "$scratch"
yarn compile
./node_modules/.bin/mocha "$@"
