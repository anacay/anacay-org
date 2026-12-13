# Release record: anacay.org

- **Date:** 2026-10-08
- **What:** One static page at anacay.org listing the open, non-commercial work Anacay supports ("Built by people, for people"). Links to cpp.anacay.org and anacay.com.
- **Repo:** https://github.com/anacay/anacay-org (public, `main`)
- **Worker:** `anacay-org` (Cloudflare account that also holds anacay.com)
- **Deployed version:** `1352f1ee-bd49-4262-a699-5f5c1ddc4a27` at 100% (R3, see below; previously `8aff1d72-7325-4dcd-bf91-fbb109712aa2`, R2; before that `22cc3c23-3169-4b3e-a4ff-066b337cb003`, social card; before that `634f296a-e898-4772-a98b-31cd57346b43`, "Who's behind this")
- **Custom domains:** anacay.org, www.anacay.org (attached with `wrangler triggers deploy`; no DNS conflicts)
- **Also on:** nothing else. workers.dev (https://anacay-org.martinez-giol.workers.dev) and preview URLs are off in the dashboard and in `wrangler.jsonc` (review B5).

## Steps

1. Confirmed anacay.org is an active zone in the same Cloudflare account as anacay.com.
2. `git init`, first commit, created the public repo anacay/anacay-org and pushed.
3. `wrangler versions upload` refused (Worker didn't exist yet), so ran `wrangler deploy` once with routes commented out (workers.dev only). Previews: `10b8c777` (first page), `13ad482a` (new title and lede); approved.
4. Committed the index.html change, uncommented the routes in `wrangler.jsonc`, `wrangler versions upload` (`f969c248`), `wrangler versions deploy` at 100%, `wrangler triggers deploy`.

## Verification (2026-10-08)

- `curl -I https://anacay.org` → `HTTP/2 200`, `content-security-policy: default-src 'none'; style-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'; upgrade-insecure-requests`
- `curl -I https://www.anacay.org` → `HTTP/2 200`, same CSP
- Page links to `https://cpp.anacay.org/` and `https://anacay.com/`.
- `dig MX anacay.org` → `5 mta-gw.infomaniak.ch.`

## Update, same day: "Who's behind this"

- **Change:** a "Who's behind this" section in `public/index.html` (`#behind`: the founders, Yadira Santos and Guillermo Martinez, with LinkedIn links and "Write to them" through anacay.com), and a `.behind` rule in `public/style.css`. Commit `7547566`.
- **Deploy:** `wrangler versions upload` (`634f296a-e898-4772-a98b-31cd57346b43`), then `wrangler versions deploy` at 100%. No `triggers deploy`: routes and DNS unchanged.
- **Verification:**
  - `https://anacay.org` → `HTTP/2 200`, same CSP as above; the page has `<h2 id="behind">Who’s behind this</h2>`, and the live `style.css` carries `.behind`. The new page reached the edge about 60 seconds after the deploy.
  - `https://www.anacay.org` → 200.
  - anacay.com unchanged (etag `e2b113528f2a0a5892580e80e714382b`).
- **Rollback:** `npx wrangler versions deploy f969c248-d488-4d80-93fa-3cdfe1058823@100%`.

## Update, 9 October 2026: social share card

- Social share card (og/twitter meta, `public/og/card.jpg`), commit `a1a886c`, deployed as `22cc3c23-3169-4b3e-a4ff-066b337cb003` at 100% (created 2026-10-10 01:24 UTC). Not recorded at the time; confirmed on 2026-12-12 by matching the live page byte for byte against `a1a886c`.

## R2, 12 December 2026

- **What changed:**
  - `public/index.html`: anacay.org now links only to the Capacity Planning Practice and anacay.com. New meta/og description and lede ("the non-commercial side of Anacay"); "Write to them" now goes to `mailto:cpp@anacay.org` instead of anacay.com/contact; the "Around Anacay" section (anacay.com, Sentient Minds on YouTube and Substack, Anacay on LinkedIn) removed; footer reworded; JSON-LD `WebPage` block added (publisher Anacay with its founders; main entity the Capacity Planning Practice).
  - New `public/robots.txt` (`Content-Signal: search=yes, ai-input=yes, ai-train=yes`, sitemap, pointer to llms.txt), `public/sitemap.xml`, `public/llms.txt`.
  - `public/_headers` and `public/style.css` unchanged.
- **Code:** commit `40e5685` on `r2`, PR #1, merge `902f2e9` on `main`.
- **Deploy:** from `main` at `902f2e9`, `wrangler versions upload` (`8aff1d72-7325-4dcd-bf91-fbb109712aa2`), then `wrangler versions deploy 8aff1d72-7325-4dcd-bf91-fbb109712aa2@100%`. No `triggers deploy`: routes and DNS unchanged. Cache purged after the deploy.
- **Rollback:** `npx wrangler versions deploy 22cc3c23-3169-4b3e-a4ff-066b337cb003@100%`.
- **Verification (2026-12-12, 30 s after the purge; all pass both plain and with `?cb=<timestamp>`):**
  - `https://anacay.org/` → 200; contains "non-commercial side" and "cpp@anacay.org"; no "Sentient Minds".
  - `https://www.anacay.org/` → 200.
  - `https://anacay.org/robots.txt` has `Content-Signal: search=yes, ai-input=yes, ai-train=yes` and `Sitemap: https://anacay.org/sitemap.xml`.
  - `https://anacay.org/sitemap.xml` and `https://anacay.org/llms.txt` → 200.
  - CSP unchanged: `default-src 'none'; style-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'; upgrade-insecure-requests`.
  - `https://cpp.anacay.org/` → 200.

## R3, 13 December 2026

Handover review (2026-12-13), section D.

- **What changed:**
  - `public/index.html`, copy fixes:
    - D1: "It gives time, hosting and a home on the web." → "It gives hosting and a home on the web." (same change in `public/llms.txt`);
    - D2: "Co-founder; started the Capacity Planning Practice" → "Co-Founder; …";
    - D3: "It starts from a seed paper, published as a request for comments." → "It holds a seed paper, case studies and publications, all open for comment."
    - LinkedIn links kept (D4). JSON-LD unchanged and still parses.
  - New `public/404.html` ("Not found", one link home, noindex; existing CSS only) and `"not_found_handling": "404-page"` in `wrangler.jsonc` (E1).
  - `"account_id": "683ad867d8c06c5fefc81d9f8e99fca1"` in `wrangler.jsonc`, confirmed with `wrangler whoami`; top comment updated (E2, E3).
  - New `LICENSE`, all rights reserved (E5).
  - README rewritten; new `CLAUDE.md`; new `package.json` pinning wrangler 4.173.1, with `package-lock.json`; new `scripts/verify-live.sh` (D6, E4). `.claude/settings.local.json` gitignored.
  - This record renamed from `RELEASE_RECORD_ANACAY_ORG_R1.md` (D5); first line now "# Release record: anacay.org".
  - `public/sitemap.xml` lastmod 2026-12-13.
  - `public/_headers`, `public/style.css`, `public/robots.txt` and `public/og/` unchanged.
- **Code:** four commits on `r3` (`3835e08`, `386db18`, `9e129fd`, `618d021`), PR #2, merge `875a70f` on `main`. Branches `r2` and `r3` deleted, local and remote (D7).
- **Deploy:** from `main` at `875a70f`, `npm run upload` (`1352f1ee-bd49-4262-a699-5f5c1ddc4a27`), then `npx wrangler versions deploy 1352f1ee-bd49-4262-a699-5f5c1ddc4a27@100%`. No `triggers deploy`: routes and DNS unchanged.
- **Preview:** none. workers.dev and preview URLs are off for this Worker (error 1042), so the version was checked locally with `npx wrangler dev` before the deploy: `/` 200 with the new copy; `/no-such-page-r3` 404 with "Not found"; robots.txt, sitemap.xml and llms.txt 200; CSP as in `_headers`.
- **Cache:** purged in the dashboard after the deploy.
- **Verification (2026-12-13, 30 s after the purge, `npm run verify:live`):**

  ```
  == plain
  ok    https://anacay.org/ -> 200
  ok    https://www.anacay.org/ -> 200
  ok    https://anacay.org/robots.txt -> 200, body has "Sitemap: https://anacay.org/sitemap.xml"
  ok    https://anacay.org/sitemap.xml -> 200
  ok    https://anacay.org/llms.txt -> 200
  ok    https://anacay.org/ CSP matches public/_headers
  ok    https://anacay.org/no-such-page-r3 -> 404, body has "Not found"
  == ?cb=1797192127
  ok    https://anacay.org/?cb=1797192127 -> 200
  ok    https://www.anacay.org/?cb=1797192127 -> 200
  ok    https://anacay.org/robots.txt?cb=1797192127 -> 200, body has "Sitemap: https://anacay.org/sitemap.xml"
  ok    https://anacay.org/sitemap.xml?cb=1797192127 -> 200
  ok    https://anacay.org/llms.txt?cb=1797192127 -> 200
  ok    https://anacay.org/?cb=1797192127 CSP matches public/_headers
  ok    https://anacay.org/no-such-page-r3?cb=1797192127 -> 404, body has "Not found"
  verify-live: all checks passed
  ```
- **Rollback:** `npx wrangler versions deploy 8aff1d72-7325-4dcd-bf91-fbb109712aa2@100%`.
- **Follow-up (branch `r3-record`, config and docs only, no deploy):** `wrangler.jsonc` sets `"workers_dev": false` and `"preview_urls": false` to match the dashboard (review B5); README and CLAUDE.md release steps now say to check locally with `npx wrangler dev`; this R3 entry.

## Not touched

- anacay.com, its zone, the `anacay-site` Worker, the anacay/anacay-web repo.
- Existing anacay.org DNS records (MX, SPF, DKIM, DMARC, autoconfig, autodiscover). Cloudflare Email Routing not enabled; cpp@anacay.org stays on Infomaniak.

## Updating

Edit `public/`, then `npm run upload`, check locally with `npx wrangler dev`, `npx wrangler versions deploy <id>@100%`, purge the anacay.org cache in the dashboard, `npm run verify:live`, and append the release here. See README.md.
