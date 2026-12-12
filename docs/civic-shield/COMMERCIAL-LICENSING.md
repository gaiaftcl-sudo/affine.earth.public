# Affine Civic Shield — Direct Self-Serve Commercial Licensing (`Affine-Commercial-Sovereign-1.0`)

**Licensor:** Affine.Earth LLC · Norwich, Connecticut (`https://affine.earth`)
**Direct Self-Serve Activation:** `https://affine.earth/access`
**Live Licensing Schedule API:** `GET https://affine.earth/v1/civic-shield/licensing`
**Zero User Surveillance Guarantee:** `strict-0s-volatile-ram` Zero Data Retention (`0` telemetry beacons, `0` stored logs/emails/phone numbers).

---

## 1. Dual-License Architecture

`Affine Civic Shield` is distributed under two transparent, self-enforcing tracks:

| Track | License Identifier | Who Qualifies | Cost & Activation | Receipt Stamp |
| --- | --- | --- | --- | --- |
| **Non-Commercial & Public-Good** | `PolyForm-Noncommercial-1.0.0` | Individuals, homelabs, academic researchers, universities, charitable nonprofits, public schools, public healthcare, and government/municipal CERTs (`PolyForm NC 1.0.0 §§8–9`). | **`$0.00` Free** — instant download of `affy_civic_shield.wasm` and live `/v1/civic-shield/*` API access with zero email gates. | `commercial_production_authorized: false` |
| **Commercial Sovereign License** | `Affine-Commercial-Sovereign-1.0` | Commercial enterprises, SOCs, MSSPs, MDRs, cloud/security vendors, and OEM hardware/software embedders. | Direct on `https://affine.earth/access` (`0%` third-party aggregator cut). | `commercial_production_authorized: true`, `underwriting_audit_grade: true`, `eu_us_sovereign_sla: true` |

---

## 2. Direct Commercial Plans (Settled Direct on Affine.Earth)

1. **Direct Pay-As-You-Go API & SOAR Dispositions (`civic-shield-payg-api`):**
   - Fund a prepaid balance directly on `https://affine.earth/access` using any of the 11 whitelisted regulated USD/EUR stablecoins (zero third-party intermediary fee).
   - Passing your issued `Authorization: Bearer aff_live_...` credential on `POST /v1/civic-shield/dispositions` automatically upgrades every cryptographic `AMB-128` receipt to `license_id: "Affine-Commercial-Sovereign-1.0"` and `commercial_production_authorized: true`.
2. **Protected Organization Annual Commercial Seat (`civic-shield-org-annual` — `\$2,400 / org / year`):**
   - Grants full commercial production rights for one protected organization, commercial edge deployment of `affy_civic_shield.wasm` (`< 32 KiB`, zero-float), underwriting audit-grade `AMB-128` receipts, and EU (`FI` / `DE`) + US regional Zero-Data-Retention routing SLA.
3. **OEM / MSSP Multi-Tenant Embedded License (`civic-shield-oem-mssp` — from `\$24,000 / year`):**
   - Grants redistribution and OEM embedding rights for `affy_civic_shield.wasm` inside commercial SIEM, SOAR, EDR, email-gateway, and MCP agent security products, with direct per-tenant commercial receipt signing.

---

## 3. Required Notice Preservation

Every redistribution of `affy_civic_shield.wasm` or integration artifacts must preserve the embedded plain-text notice:

```text
Required Notice: Copyright AFFINE EARTH LLC (https://affine.earth)
```
