# anacay.org

The non-commercial side of Anacay. One static page listing the open work Anacay supports; today the Capacity Planning Practice (cpp.anacay.org) is its only project. It is non-commercial, not a non-profit: don't call it "non-profit". Contact: cpp@anacay.org. One closing line points to anacay.com.

No build step, no scripts, no tracking. An assets-only Cloudflare Worker (`anacay-org`) serves `public/`; see `wrangler.jsonc`.

## Files in `public/`

| File | What it is |
|---|---|
| `index.html` | The page, with its JSON-LD and social-card meta |
| `404.html` | "Not found" page, noindex (served via `not_found_handling`) |
| `style.css` | The only stylesheet |
| `_headers` | Security headers, including the strict CSP |
| `robots.txt`, `sitemap.xml`, `llms.txt` | For search engines and AI assistants |
| `og/card.jpg` | Social share card |

## Change and ship

1. `git checkout -b <branch>`, edit `public/`, open a PR.
2. `npm install` (once), then `npm run upload`. Note the version ID and preview URL.
3. Check locally with `npx wrangler dev` (this Worker has no preview URLs or workers.dev address).
4. `npx wrangler versions deploy <id>@100%`
5. Purge the anacay.org cache in the Cloudflare dashboard.
6. `npm run verify:live` (every check runs plain and with `?cb=`).
7. Append the release to `RELEASE_RECORD.md`, with the new and previous version IDs.

`npm run status` shows what is live.

**Rollback:** `npx wrangler versions deploy <previous id>@100%`, taking the previous version ID from `RELEASE_RECORD.md`; then purge and verify.

## Who can deploy

A member of the Cloudflare account (`account_id` in `wrangler.jsonc`), signed in with their own `npx wrangler login`. Today that's Guillermo (handover review B2).

## Dashboard-owned, not in this repo

- DNS for anacay.org.
- The mail records (cpp@anacay.org is on Infomaniak).
- Zone settings.

The custom domains (anacay.org, www.anacay.org) are declared in `wrangler.jsonc`. `compatibility_date` has no effect on an assets-only Worker (review E3).

## Ownership

Owner: Guillermo Martinez, until handed over, instance by instance (review section B).
