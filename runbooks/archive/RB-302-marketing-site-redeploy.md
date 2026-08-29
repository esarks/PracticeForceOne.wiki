# RB-302 — Marketing Site Redeploy (practiceforceone.com)

**Covers:** publishing changes to the static marketing landing page on Firebase Hosting.

## Trigger
- Content/asset change in `business/marketing-site/` (static `index.html` + `assets/`).

## Preconditions & access
- gcloud authed as ptm@esarks.com (the Firebase CLI's own token path is broken/interactive — do NOT use `firebase deploy`; the REST flow below is the working method).
- Python available (the deploy script drives the Hosting REST API).

## Steps
1. Edit the site under `business/marketing-site/`.
2. Deploy:
   ```powershell
   cd business\marketing-site
   python fb-deploy.py "$(gcloud auth print-access-token)"
   ```
   The script performs the full Hosting REST flow: create version → populateFiles (sha256-of-gzip hashes) → upload → finalize → release. The `x-goog-user-project: claimsprocessing` header is baked in (required — without it quota routes to gcloud's shared project and 403s).
3. Verify at https://practiceforceone.web.app immediately, then https://practiceforceone.com (CDN may lag a minute).

## Verification
- Page renders the change on BOTH URLs; `curl -s -o /dev/null -w '%{http_code}' https://practiceforceone.com` = 200.

## Rollback / abort
- Firebase Hosting keeps prior releases: console → Hosting → release history → rollback (one click), or re-deploy the previous content.

## Escalation
- 403s during deploy → token expired (re-run with a fresh `print-access-token`) or the user-project header issue; cert/DNS-level failures → RB-301.

## Last rehearsed
2026-06-12 — site serving verified end-to-end through the DNS migration; deploy method proven in the prior session (recorded in `pfo-landing-firebase-hosting` memory).
