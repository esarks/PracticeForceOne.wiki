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
- **Why `@recentermed.com` blocked delivery initially:** `recentermed.com` routes inbound mail through **Proofpoint Essentials** (`0 mx1-us1.ppe-hosted.com.` and `0 mx2-us1.ppe-hosted.com.`). Proofpoint quarantined the message due to **two specific compliance gaps** (both now resolved in Cloud DNS and `EmailService.script`):
  1. **Missing DNS Authentication Records (`SPF` and `DMARC`) on `practiceforceone.com` (and `practiceforceone.net`) — NOW LIVE IN GOOGLE CLOUD DNS.**
  2. **Missing RFC 5322 Mandatory Headers (`Date:` and `Message-ID:`) and `EHLO localhost` in `EmailService.script` — NOW FIXED IN `EmailService.script`.**

---

## 2. Live Google Cloud DNS Records (`claimsprocessing` Project)

Both `practiceforceone.com.` (zone `practiceforceone-com`) and `practiceforceone.net.` (zone `practiceforceone-net`) are hosted in **Google Cloud DNS** inside the `claimsprocessing` GCP project (`ns-cloud-d1.googledomains.com.` – `ns-cloud-d4.googledomains.com.`).

### 2.1 Live DNS Records Applied (`2026-10-29`)

| Zone | Record Name | Type | TTL | Live `rrdatas` Value(s) | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `practiceforceone-com` | `practiceforceone.com.` | `TXT` | `3600` | `"v=spf1 include:_spf.google.com ~all"`<br>`"hosting-site=practiceforceone"`<br>`"google-site-verification=1IjAm0GaO_azB36CzlrWM7bkbpoBD6k84qiWXR-4Bzk"` | **LIVE** |
| `practiceforceone-com` | `_dmarc.practiceforceone.com.` | `TXT` | `3600` | `"v=DMARC1; p=none; pct=100; rua=mailto:support@practiceforceone.com; adkim=r; aspf=r"` | **LIVE** |
| `practiceforceone-net` | `practiceforceone.net.` | `TXT` | `3600` | `"v=spf1 include:_spf.google.com ~all"`<br>`"google-site-verification=6QnXn5Hpn8Y80Iou_TBgwuzP6hkLoO_aEQXXvEzxa6M"` | **LIVE** |
| `practiceforceone-net` | `_dmarc.practiceforceone.net.` | `TXT` | `3600` | `"v=DMARC1; p=none; pct=100; rua=mailto:support@practiceforceone.com; adkim=r; aspf=r"` | **LIVE** |

---

### 2.2 Optional Step — Custom 2048-bit DKIM Key in Google Workspace Admin (`google._domainkey`)
By default, Google Workspace signs outbound messages with its default `gappssmtp.com` DKIM key, which passes SPF alignment under our `adkim=r; aspf=r` DMARC policy. To also sign with a custom `d=practiceforceone.com` DKIM key:

1. Sign in to **[Google Admin Console](https://admin.google.com)** as the Workspace administrator for `practiceforceone.com`.
2. Navigate to **Apps $\rightarrow$ Google Workspace $\rightarrow$ Gmail $\rightarrow$ Authenticate email**.
3. Select domain **`practiceforceone.com`** and click **Generate new record**:
   - **DKIM key bit length:** `2048-bit`
   - **Prefix selector:** `google`
4. Copy the generated TXT value (`v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8A...`) and add it to Cloud DNS zone `practiceforceone-com` under `google._domainkey.practiceforceone.com.`, then click **Start authentication** in Google Admin Console.

---

## 3. Application-Layer SMTP Compliance Fixes (`EmailService.script` & `PortalMessagesRoutes.script`)

1. **Mandatory RFC 5322 Headers in [`EmailService.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/EmailService.script#L375-L565)** (**FIXED**):
   - **`Date:`**: Emits a standard RFC 1123 / RFC 5322 UTC timestamp (`DateTimeFormatter.RFC_1123_DATE_TIME`) on every outbound email (`sendEmailWithOutcome` and `sendEmailWithAttachment`) so Proofpoint never triggers `MISSING_DATE`.
   - **`Message-ID:`**: Emits a globally unique RFC 5322 Message-ID (`<uuid@practiceforceone.com>`) on every outbound email so Proofpoint never triggers `MISSING_MID`.
   - **`Reply-To:`**: Emits `Reply-To: PracticeForceOne <support@practiceforceone.com>`.
   - **`EHLO practiceforceone.com`**: Uses the real sending domain in `EHLO` (both pre-TLS and post-STARTTLS) rather than `EHLO localhost`.

2. **Support Ticket Admin Notification Roles in [`PortalMessagesRoutes.script`](file:///c:/Users/ptm/OneDrive/Documents/GitHub/ArchitectsCompanion/jac2024/app/com/claimsprocessing/util/PortalMessagesRoutes.script#L242-L250)** (**FIXED**):
   - Queries `LOWER(COALESCE(u.role,'')) IN ('system_admin', 'super_admin')` plus the ticket creator, ensuring `angelie@recentermed.com` and `jhenault@recentermed.com` (`super_admin`) receive Support Ticket notifications alongside `ptm@esarks.com` (`system_admin`).

---

## 4. Verification Commands

Run these commands in PowerShell to confirm `SPF` and `DMARC` are live in public DNS:

```powershell
# 1. Verify SPF on practiceforceone.com
Resolve-DnsName -Name practiceforceone.com -Type TXT

# 2. Verify DMARC on _dmarc.practiceforceone.com
Resolve-DnsName -Name _dmarc.practiceforceone.com -Type TXT

# 3. Verify SPF on practiceforceone.net
Resolve-DnsName -Name practiceforceone.net -Type TXT

# 4. Verify DMARC on _dmarc.practiceforceone.net
Resolve-DnsName -Name _dmarc.practiceforceone.net -Type TXT
```
