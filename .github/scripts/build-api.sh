#!/usr/bin/env bash
# Validate the data, then regenerate the static API (site/public/v1 and
# site/public/openapi.json) and the verification aggregate
# (data/_verify/status.json) with the pinned TechEngine, and check the result.
# pages.yml runs this before publishing.
#
# Needs the TechEngine submodule checked out and its
# dependencies installed: python -m pip install -e ./TechEngine
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
export TECHAPI_DATA_DIR="$PWD/data"

# The dump writes links that open as written, so it needs the address the site
# is served from, and it stamps the manifest with the data release: the UTC
# date of the commit being built, as in the release tag data-YYYY.MM.DD.
export TECHAPI_BASE_URL="${TECHAPI_BASE_URL:-https://gettechapi.github.io/TechAPI}"
# A release already tagged on this commit keeps its name. A second release on
# the same UTC day gets a suffix (data-2026.12.16.2), so two different states of
# the data never share a version.
data_version() {
  local day head tags
  day="data-$(TZ=UTC git log -1 --format=%cd --date=format-local:%Y.%m.%d)"
  head=$(git rev-parse HEAD)
  tags=$(git ls-remote --tags origin "refs/tags/${day}*" 2>/dev/null | grep -v '\^{}' || true)
  if [ -z "$tags" ]; then echo "$day"; return; fi
  if printf '%s\n' "$tags" | grep -q "^$head"; then
    printf '%s\n' "$tags" | grep "^$head" | head -1 | sed 's#.*refs/tags/##'; return
  fi
  echo "$day.$(( $(printf '%s\n' "$tags" | wc -l) + 1 ))"
}
export TECHAPI_DATA_VERSION="${TECHAPI_DATA_VERSION:-$(data_version)}"

# Engine steps run with every proxy pointed at a closed local port, so a
# future engine change cannot make this job reach third-party sites.
offline() {
  local p=http://127.0.0.1:9
  HTTP_PROXY=$p HTTPS_PROXY=$p ALL_PROXY=$p http_proxy=$p https_proxy=$p all_proxy=$p \
    NO_PROXY= no_proxy= "$@"
}

echo "::group::Bundled validator"
python -m app.validate
echo "::endgroup::"

# From the repository root, TechAPI's own app/ package would shadow the engine's.
cd TechEngine

echo "::group::Engine validator and integrity gate"
offline python -m app.validate
offline python integrity_check.py ../data --strict
echo "::endgroup::"

echo "::group::Generate the API"
# Start from an empty v1/ except the hand-made games pointer, so the output is
# exactly what this data produces, whatever git still tracks. A leftover
# techapi.db would make the dump stale: seeding only inserts new slugs.
mkdir -p ../site/public/v1
find ../site/public/v1 -mindepth 1 -maxdepth 1 ! -name games -exec rm -rf {} +
rm -f ../site/public/openapi.json techapi.db
offline python -m app.verify status --output ../data/_verify/status.json
offline python -m app.dump --output ../site/public
echo "::endgroup::"

offline python ../.github/scripts/check_dump.py ../site/public ../data
