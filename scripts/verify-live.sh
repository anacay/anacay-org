#!/usr/bin/env bash
# Live checks for anacay.org. Each check runs twice: plain, and with ?cb=<epoch>
# to get past the edge cache. Exits non-zero if any check fails.
# Run after a deploy and the cache purge: npm run verify:live
set -u

cd "$(dirname "$0")/.."

CB="cb=$(date +%s)"
FAIL=0

# The CSP exactly as declared in public/_headers.
CSP_EXPECTED="$(sed -n 's/^[[:space:]]*Content-Security-Policy:[[:space:]]*//p' public/_headers | tr -d '\r')"
if [ -z "$CSP_EXPECTED" ]; then
  echo "FAIL  no Content-Security-Policy line in public/_headers"
  exit 1
fi

pass() { echo "ok    $1"; }
fail() { echo "FAIL  $1"; FAIL=1; }

# check_status URL EXPECTED_CODE [BODY_MUST_CONTAIN]
check_status() {
  local url="$1" want="$2" needle="${3:-}" body code
  body="$(mktemp)"
  code="$(curl -sS -o "$body" -w '%{http_code}' "$url")" || code="curl-error"
  if [ "$code" != "$want" ]; then
    fail "$url -> $code (expected $want)"
  elif [ -n "$needle" ] && ! grep -qF -- "$needle" "$body"; then
    fail "$url -> $code, but body lacks \"$needle\""
  else
    pass "$url -> $code${needle:+, body has \"$needle\"}"
  fi
  rm -f "$body"
}

check_csp() {
  local url="$1" got
  got="$(curl -sS -D - -o /dev/null "$url" | tr -d '\r' | sed -n 's/^[Cc]ontent-[Ss]ecurity-[Pp]olicy:[[:space:]]*//p')"
  if [ "$got" = "$CSP_EXPECTED" ]; then
    pass "$url CSP matches public/_headers"
  else
    fail "$url CSP mismatch"
    echo "      expected: $CSP_EXPECTED"
    echo "      got:      ${got:-<none>}"
  fi
}

for q in "" "?$CB"; do
  echo "== ${q:-plain}"
  check_status "https://anacay.org/$q" 200
  check_status "https://www.anacay.org/$q" 200
  check_status "https://anacay.org/robots.txt$q" 200 "Sitemap: https://anacay.org/sitemap.xml"
  check_status "https://anacay.org/sitemap.xml$q" 200
  check_status "https://anacay.org/llms.txt$q" 200
  check_csp "https://anacay.org/$q"
  check_status "https://anacay.org/no-such-page-r3$q" 404 "Not found"
done

if [ "$FAIL" -ne 0 ]; then
  echo "verify-live: FAILED"
  exit 1
fi
echo "verify-live: all checks passed"
