# RB-301 — DNS & SSL Certificate Operations

**Covers:** the practiceforceone.com/.net DNS architecture and the diagnosis/repair of "site unreachable / certificate error / domain not verifying." **Performed live end-to-end:** 2026-06-12 (Network Solutions → Google Cloud DNS delegation, Firebase + Cloud Run certificate provisioning).

## Architecture (the map you need before touching anything)
- **Registrar:** Network Solutions (founder's account) — holds only the **NS delegation**: `.com` → `ns-cloud-d1..d4.googledomains.com` (all four), `.net` → `ns-cloud-d1/d2` (their UI capped at two; fine — each is anycast).
- **DNS records:** Google Cloud DNS, project `claimsprocessing`, zones `practiceforceone-com` / `practiceforceone-net`. ALL record changes happen here: `gcloud dns record-sets ... --zone=<zone> --project=claimsprocessing`. The registrar console is never needed again except for NS changes.
- **.com** = marketing (Firebase Hosting site `practiceforceone`): apex A → `199.36.158.100`, TXT `hosting-site=practiceforceone` + google-site-verification + `_acme-challenge`, `www` CNAME → `practiceforceone.web.app`.
- **.net** = application (Cloud Run): apex A → `216.239.32/34/36/38.21` + AAAA, `api`/`www` CNAME → `ghs.googlehosted.com`. Domain mappings: `gcloud beta run domain-mappings list --region us-central1`.

## Trigger
- Browser shows `ERR_CERT_COMMON_NAME_INVALID` / "connection not private" on a product domain.
- A domain stops resolving, or a new subdomain/record is needed.

## Steps — diagnosis decision tree

1. **What does the registry say?** (truth for delegation, no cache):
   ```powershell
   nslookup -type=NS practiceforceone.com 192.5.6.30   # a gtld server
   ```
   Not the ns-cloud-d* servers → the registrar change didn't save → fix at Network Solutions (their dialog intermittently rejects google NS with "we don't recognize this nameserver" — retrying works; the Custom Nameserver area is a dead end, ignore that hint).
2. **What does public DNS serve?**
   ```powershell
   nslookup practiceforceone.com 8.8.8.8; nslookup -type=TXT practiceforceone.com 8.8.8.8
   ```
   Registry right but records wrong → fix in Cloud DNS (`gcloud dns record-sets list --zone=practiceforceone-com --project=claimsprocessing`).
3. **What do Google's certificate checkers see?** (they cache independently — public-DNS-correct can still be checker-stale for hours):
   - Firebase (.com): `GET https://firebasehosting.googleapis.com/v1beta1/projects/claimsprocessing/sites/practiceforceone/customDomains` with `Authorization: Bearer $(gcloud auth print-access-token)` + header `x-goog-user-project: claimsprocessing`. Read `hostState` / `ownershipState` / `cert.state`.
   - Cloud Run (.net): `gcloud beta run domain-mappings describe --domain practiceforceone.net --region us-central1`.
4. **Interpret:**
   - `HOST_MISMATCH` / "configure DNS" + correct public DNS → checker cache; self-heals (minutes–hours). No action.
   - `HOST_ACTIVE` + `OWNERSHIP_MISSING` → TXT not seen yet (same cache logic) — cert flow: VALIDATING → PROPAGATING → ACTIVE.
   - Browser cert error while `cert.state != ACTIVE/cert not issued` → expected interim; the placeholder cert doesn't carry the domain. Wait; don't churn records (changes reset checker progress).
   - Stuck > ~24h → verify the exact TXT/A values against what the API's `requiredDnsUpdates`/`resourceRecords` demand; fix in Cloud DNS; re-wait.

## Steps — common changes
- **Add/change a record:** `gcloud dns record-sets create|update <name>. --zone=<zone> --project=claimsprocessing --type=A|CNAME|TXT --ttl=3600 --rrdatas=...` — never at the registrar.
- **Marketing site redeploy** is RB-302 (`business/marketing-site/fb-deploy.py` + gcloud token).

## Verification
- `curl -s -o /dev/null -w '%{http_code}' https://<domain>` returns 200 with no TLS error; cert states read ACTIVE/Ready; `/api/health` reachable via api.practiceforceone.net for the app path.

## Rollback / abort
- DNS: re-point records to prior values (zones are versionless — record prior values before changing; `gcloud dns record-sets list` output into the AGENTS.md note).
- Registrar NS rollback to worldnic would re-orphan the Google zones — only with founder sign-off.

## Escalation
- Registrar UI refuses valid changes repeatedly → Network Solutions support performs NS changes directly.
- Cert stuck > 48h with verifiably correct DNS → Google support / re-create the custom-domain mapping.

## Last rehearsed
2026-06-12, Agent1 + founder — full live migration (delegation, both certs through provisioning, app verified healthy throughout).
