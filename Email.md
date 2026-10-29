# PracticeForceOne® — External Email Deliverability & Proofpoint / M365 Compliance Guide (`Email.md`)

**Date:** October 29, 2026  
**Sending Identity:** `support@practiceforceone.com` (`smtp.gmail.com:587`)  
**Target Scope:** Outbound Email Delivery Outside the Google/Gmail Ecosystem (e.g., `recentermed.com` behind Proofpoint Essentials `mx1-us1.ppe-hosted.com` / `mx2-us1.ppe-hosted.com`, Microsoft 365 Defender, Mimecast, Barracuda)

---

## 1. Root Cause Analysis: Why Emails Delivered to `@gmail.com` / `@esarks.com` Returned `250 OK` But Were Blocked at `@recentermed.com`

### 1.1 Live Cloud Run Telemetry (`TKT-1001`)
When Jennie Henault (`jhenault@recentermed.com`) opened Support Ticket **`TKT-1001`** on **PREPROD** (`claimsprocessing-api-shadow`), [`EmailService.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EmailService.script) connected to `smtp.gmail.com:587` and transmitted two notification emails:

```text
2026-10-29T19:50:47.223Z claimsprocessing-api-shadow [EmailService] Connecting to smtp.gmail.com:587
2026-10-29T19:50:48.959Z claimsprocessing-api-shadow [EmailService] Email sent successfully to jhenault@recentermed.com
2026-10-29T19:50:48.959Z claimsprocessing-api-shadow [EmailService] Connecting to smtp.gmail.com:587
2026-10-29T19:50:50.973Z claimsprocessing-api-shadow [EmailService] Email sent successfully to ptm@esarks.com
```

- **Why `@gmail.com` and `@esarks.com` succeeded:** Both `gmail.com` and `esarks.com` are hosted on Google Workspace (`smtp.gmail.com`), which trusts the authenticated Google Workspace session (`support@practiceforceone.com`) internally.
- **Why `@recentermed.com` blocked delivery:** `recentermed.com` routes inbound mail through **Proofpoint Essentials** (`0 mx1-us1.ppe-hosted.com.` and `0 mx2-us1.ppe-hosted.com.`). Proofpoint quarantined the message due to **two specific compliance gaps**:
  1. **Missing DNS Authentication Records (`SPF`, `DKIM`, and `DMARC`) on `practiceforceone.com`.**
  2. **Missing RFC 5322 Mandatory Headers (`Date:` and `Message-ID:`) and `EHLO localhost` in `EmailService.script`.**

---

## 2. Current vs. Required DNS Records for `practiceforceone.com`

### 2.1 Current DNS State Observed (`ns-cloud-d1..d4.googledomains.com`)
Querying public DNS for `practiceforceone.com` currently returns:
- `TXT` on `practiceforceone.com`:
  - `"hosting-site=practiceforceone"`
  - `"google-site-verification=1IjAm0GaO_azB36CzlrWM7bkbpoBD6k84qiWXR-4Bzk"`
- **`SPF` (`v=spf1 ...`)**: **MISSING (`NONE`)**
- **`DMARC` (`_dmarc.practiceforceone.com`)**: **MISSING (`NONE`)**
- **`DKIM` (`google._domainkey.practiceforceone.com`)**: **MISSING (`NONE`)**

External enterprise gateways (Proofpoint Essentials, Mimecast, Microsoft 365) automatically quarantine or reject messages from domains lacking `SPF` and `DMARC`.

---

### 2.2 Step-by-Step DNS Setup (Google Domains / Squarespace Domains for `practiceforceone.com`)

Log in to your DNS provider for **`practiceforceone.com`** (Google Domains / Squarespace DNS using nameservers `ns-cloud-d1.googledomains.com` – `ns-cloud-d4.googledomains.com`) and add the following **3 `TXT` records**:

#### Record 1 — SPF (`Sender Policy Framework`)
Authorizes Google Workspace (`smtp.gmail.com`) to send mail on behalf of `@practiceforceone.com`:

| Field | Value |
| :--- | :--- |
| **Host / Name** | `@` *(or leave blank for root `practiceforceone.com`)* |
| **Type** | `TXT` |
| **TTL** | `3600` (1 hour) |
| **Data / Value** | `v=spf1 include:_spf.google.com ~all` |

> **Note:** Keep your existing root `TXT` values (`hosting-site=practiceforceone` and `google-site-verification=...`) and add `v=spf1 include:_spf.google.com ~all` as an additional `TXT` value on `@`.

---

#### Record 2 — DMARC (`Domain-based Message Authentication, Reporting & Conformance`)
Instructs Proofpoint, Microsoft 365, Yahoo, and other gateways how to evaluate SPF/DKIM alignment for `practiceforceone.com`:

| Field | Value |
| :--- | :--- |
| **Host / Name** | `_dmarc` |
| **Type** | `TXT` |
| **TTL** | `3600` (1 hour) |
| **Data / Value** | `v=DMARC1; p=none; pct=100; rua=mailto:support@practiceforceone.com; adkim=r; aspf=r` |

*(Once SPF and DKIM are verified for 7 days, you can tighten `p=none` to `p=quarantine`.)*

---

#### Record 3 — DKIM (`DomainKeys Identified Mail` in Google Workspace Admin)
Cryptographically signs every outbound email from `support@practiceforceone.com` so Proofpoint (`recentermed.com`) can verify authenticity:

1. Sign in to **[Google Admin Console](https://admin.google.com)** as the Workspace administrator for `practiceforceone.com`.
2. Navigate to **Apps $\rightarrow$ Google Workspace $\rightarrow$ Gmail $\rightarrow$ Authenticate email**.
3. Select domain **`practiceforceone.com`** and click **Generate new record**:
   - **DKIM key bit length:** `2048-bit`
   - **Prefix selector:** `google`
4. Copy the generated TXT value (starts with `v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8A...`) and add it to your `practiceforceone.com` DNS:

| Field | Value |
| :--- | :--- |
| **Host / Name** | `google._domainkey` |
| **Type** | `TXT` |
| **TTL** | `3600` (1 hour) |
| **Data / Value** | `v=DKIM1; k=rsa; p=MIIBIjAN...` *(paste exact value from Google Admin)* |

5. Return to **Google Admin Console $\rightarrow$ Authenticate email** and click **Start authentication**.

---

## 3. Application-Layer SMTP Compliance Requirements (`EmailService.script` & `PortalMessagesRoutes.script`)

In addition to DNS (`SPF`, `DKIM`, `DMARC`), enterprise spam filters inspect the raw SMTP envelope and RFC 5322 headers:

1. **Mandatory RFC 5322 Headers in [`EmailService.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EmailService.script#L407-L416)**:
   - **`Date:`**: Must include an RFC 5322 / RFC 2822 timestamp (e.g., `Thu, 29 Oct 2026 19:50:48 +0000`). Omitting `Date:` triggers Proofpoint's `MISSING_DATE` rule.
   - **`Message-ID:`**: Must include a globally unique ID scoped to the sender domain (`<uuid@practiceforceone.com>`). Omitting `Message-ID:` triggers Proofpoint's `MISSING_MID` rule.
   - **`EHLO practiceforceone.com`**: Use the real sending domain in `EHLO` rather than `EHLO localhost`.

2. **Support Ticket Admin Notification Roles in [`PortalMessagesRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PortalMessagesRoutes.script#L244-L250)**:
   - Currently, Support Ticket notifications query `LOWER(COALESCE(u.role,'')) = 'system_admin'` plus the ticket creator.
   - Because `angelie@recentermed.com` and `jhenault@recentermed.com` have `role = 'super_admin'` (and `vsales@recentermed.com` has `role = 'admin'`), including `'super_admin'` in the Support Ticket notification query ensures ReCenter super-admins are notified on all tickets as well.

---

## 4. Verification Commands (After Adding DNS Records)

Run these commands in PowerShell to confirm `SPF`, `DMARC`, and `DKIM` are live in public DNS:

```powershell
# 1. Verify SPF on practiceforceone.com
Resolve-DnsName -Name practiceforceone.com -Type TXT

# 2. Verify DMARC on _dmarc.practiceforceone.com
Resolve-DnsName -Name _dmarc.practiceforceone.com -Type TXT

# 3. Verify DKIM on google._domainkey.practiceforceone.com
Resolve-DnsName -Name google._domainkey.practiceforceone.com -Type TXT
```
