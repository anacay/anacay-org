# anacay.org: rules for Claude

Static site in `public/`, served by an assets-only Cloudflare Worker. See README.md.

## Rules

- Non-commercial. Never call it "non-profit". Nothing is for sale.
- CPP (cpp.anacay.org) is the only project listed.
- The only contact address is cpp@anacay.org.
- anacay.com gets one closing line, in the footer, and nothing more.
- No tracking, no analytics, no cookies.
- No scripts: no JavaScript, no Worker script. The JSON-LD block is data, not a script.
- The CSP in `public/_headers` stays strict. Don't loosen it.
- Never enable Cloudflare Email Routing (mail is on Infomaniak).
- Never touch DNS.
- Don't push or deploy unless asked.

## Release steps

1. Branch, edit `public/`, PR.
2. `npm run upload`. Note the version ID and preview URL.
3. Check locally with `npx wrangler dev` (this Worker has no preview URLs or workers.dev address).
4. `npx wrangler versions deploy <id>@100%`
5. Purge the anacay.org cache in the dashboard.
6. `npm run verify:live`
7. Append the release to `RELEASE_RECORD.md`.

Rollback: deploy the previous version ID from `RELEASE_RECORD.md`.
