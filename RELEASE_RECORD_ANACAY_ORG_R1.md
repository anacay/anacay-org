# Release record: anacay.org R1

- **Date:** 2026-10-08
- **What:** One static page at anacay.org listing the open, non-commercial work Anacay supports ("Built by people, for people"). Links to cpp.anacay.org and anacay.com.
- **Repo:** https://github.com/anacay/anacay-org (public, `main`)
- **Worker:** `anacay-org` (Cloudflare account that also holds anacay.com)
- **Deployed version:** `8aff1d72-7325-4dcd-bf91-fbb109712aa2` at 100% (R2, see below; previously `22cc3c23-3169-4b3e-a4ff-066b337cb003`, social card; before that `634f296a-e898-4772-a98b-31cd57346b43`, "Who's behind this")
- **Custom domains:** anacay.org, www.anacay.org (attached with `wrangler triggers deploy`; no DNS conflicts)
- **Also on:** https://anacay-org.martinez-giol.workers.dev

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

## Not touched

- anacay.com, its zone, the `anacay-site` Worker, the anacay/anacay-web repo.
- Existing anacay.org DNS records (MX, SPF, DKIM, DMARC, autoconfig, autodiscover). Cloudflare Email Routing not enabled; cpp@anacay.org stays on Infomaniak.

## Updating

Edit `public/`, then `npx wrangler versions upload`, check the preview URL, `npx wrangler versions deploy`.
