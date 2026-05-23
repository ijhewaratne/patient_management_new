# MindRecord — Architecture Plan
### Local-First Patient Management System for a Solo Psychiatrist (Sri Lanka)

---

## 0. Guiding Principles

| Principle | Implication |
|-----------|------------|
| **Offline-first** | Every feature works with zero internet. Sync is a background bonus, never a dependency. |
| **Local is authoritative** | Google Drive holds an encrypted backup only. Conflict resolution is unnecessary — one doctor, one active device at a time. |
| **Zero-knowledge cloud** | Google and any infrastructure provider see only opaque ciphertext. They cannot read patient data under any circumstance. |
| **Compliance by design** | SLMC registration number, ICD-10 codes, and trilingual output are built into the data model — not bolted on later. |
| **Minimal attack surface** | No web server, no public API, no third-party analytics, no crash-reporting service that phones home with data. |

---

## 1. Platform Decision

### Chosen Stack: Flutter (Dart)

Flutter is selected over Electron, React Native, or a native dual codebase for the following reasons:

- **True cross-platform binary**: A single Dart codebase compiles to a native macOS app, a native Windows app, and a native iPadOS app with one build command per target. No JavaScript bridge, no web view.
- **SQLite support is mature**: The `drift` ORM (built on `sqlite3`) is production-grade and supports SQLCipher for encrypted databases.
- **Print / PDF**: The `pdf` package generates print-ready PDFs entirely on-device, in Dart, with no native dependencies.
- **Biometric auth**: `local_auth` supports Face ID, Touch ID, and Windows Hello uniformly.
- **Active ecosystem**: Flutter has first-class support from Google and a large package ecosystem for the specific libraries needed here.

### Target Platform Matrix

| Platform | Min Version | Distribution Method |
|----------|-------------|----------------------|
| macOS | 12 Monterey | Direct `.dmg` (notarised) or Mac App Store |
| Windows | 10 (21H2+) | MSIX installer or direct `.exe` |
| iPadOS | 16 | App Store (required for distribution) |

> **iPad note**: The App Store mandates that apps do not store unencrypted sensitive health data in iCloud or unprotected locations. SQLCipher and disabling iCloud backup for the app container satisfies this.

---

## 2. Application Architecture

### 2.1 Layer Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                        PRESENTATION LAYER                       │
│  Flutter Widgets · Riverpod Providers · go_router navigation    │
├─────────────────────────────────────────────────────────────────┤
│                         DOMAIN LAYER                            │
│  Use Cases · Domain Models · Repository Interfaces              │
├──────────────────────┬──────────────────────────────────────────┤
│    DATA LAYER        │          SERVICES LAYER                  │
│  Drift (SQLCipher)   │  CryptoService · BackupService           │
│  Repository Impls    │  PrintService  · AuthService             │
│  Local FS            │  DriveService  · DrugDatabaseService     │
└──────────────────────┴──────────────────────────────────────────┘
```

### 2.2 Feature Modules

```
lib/
├── app/
│   ├── app.dart                  # Root widget, router setup
│   ├── router.dart               # go_router route definitions
│   └── theme.dart                # Material 3 theme, colour tokens
│
├── core/
│   ├── database/
│   │   ├── database.dart         # Drift AppDatabase definition
│   │   ├── tables/               # Drift table declarations
│   │   └── daos/                 # Data Access Objects per domain
│   ├── crypto/
│   │   ├── crypto_service.dart   # AES-256-GCM + Argon2id wrapper
│   │   └── key_derivation.dart   # PIN → encryption key pipeline
│   ├── auth/
│   │   ├── auth_service.dart     # PIN check, biometric, lock state
│   │   └── device_check.dart     # OS-level encryption verification
│   ├── backup/
│   │   ├── backup_service.dart   # Export → encrypt → upload
│   │   ├── restore_service.dart  # Download → decrypt → import
│   │   └── drive_client.dart     # Google Drive API v3 wrapper
│   └── print/
│       ├── print_service.dart    # Orchestrates PDF build + print
│       └── prescription_pdf.dart # PDF layout (pdf package)
│
├── features/
│   ├── lock_screen/              # PIN entry / biometric prompt
│   ├── doctor_profile/           # SLMC number, clinic details, signature
│   ├── patients/
│   │   ├── patient_list/
│   │   ├── patient_detail/       # Overview + tab strip
│   │   └── patient_form/         # New / edit patient
│   ├── sessions/
│   │   ├── session_list/
│   │   ├── session_detail/       # MSE, notes, diagnosis, plan
│   │   └── session_form/
│   ├── medications/
│   │   ├── medication_timeline/  # The core psychiatric view
│   │   ├── medication_history/
│   │   └── drug_search/          # Local drug database search
│   └── prescriptions/
│       ├── prescription_builder/ # Compose Rx items
│       └── prescription_history/
│
├── l10n/
│   ├── app_en.arb
│   ├── app_si.arb                # Sinhala
│   └── app_ta.arb                # Tamil
│
└── shared/
    ├── widgets/                  # Reusable UI components
    └── utils/                    # Date formatters, validators, etc.
```

---

## 3. Data Model

### 3.1 Entity Relationship Overview

```
DoctorProfile (1)
    │
    └──< Sessions (N)
              │
Patients (1) >┘
    │
    ├──< Sessions (N)
    │         │
    │         └──< Prescriptions (N)
    │                   │
    │                   └──< PrescriptionItems (N) >── Medications (1)
    │
    └──< MedicationHistory (N) >── Medications (1)
```

### 3.2 Table Definitions

#### `doctor_profile`
| Column | Type | Notes |
|--------|------|-------|
| `id` | INTEGER PK | Always exactly one row |
| `full_name` | TEXT | Appears on prescriptions |
| `slmc_registration_no` | TEXT NOT NULL | e.g. "SLMC/12345" |
| `qualifications` | TEXT | MBBS, MD (Psych), etc. |
| `clinic_name` | TEXT | |
| `clinic_address` | TEXT | |
| `clinic_phone` | TEXT | |
| `signature_image_path` | TEXT | Path to local PNG |
| `prescription_footer` | TEXT | Custom disclaimer text |
| `default_language` | TEXT | 'en' / 'si' / 'ta' |

#### `patients`
| Column | Type | Notes |
|--------|------|-------|
| `id` | UUID TEXT PK | Generated client-side |
| `display_id` | TEXT | Human-readable "PT-0001" |
| `full_name` | TEXT NOT NULL | |
| `date_of_birth` | DATE | ISO 8601 |
| `gender` | TEXT | 'M'/'F'/'O' |
| `nic_or_passport` | TEXT | National ID, nullable |
| `phone` | TEXT | |
| `address` | TEXT | |
| `emergency_contact_name` | TEXT | |
| `emergency_contact_phone` | TEXT | |
| `notes` | TEXT | Confidential general notes |
| `created_at` | DATETIME | |
| `updated_at` | DATETIME | |
| `is_archived` | BOOLEAN | Soft delete |

#### `sessions`
| Column | Type | Notes |
|--------|------|-------|
| `id` | UUID TEXT PK | |
| `patient_id` | UUID FK → patients | |
| `session_date` | DATETIME NOT NULL | |
| `session_type` | TEXT | 'initial' / 'follow_up' / 'emergency' |
| `chief_complaint` | TEXT | |
| `history_of_presenting_illness` | TEXT | |
| `past_psychiatric_history` | TEXT | |
| `mental_state_exam` | TEXT | Free text or structured JSON |
| `diagnoses` | TEXT | JSON array of ICD-10 codes + labels |
| `plan` | TEXT | |
| `risk_assessment` | TEXT | |
| `private_notes` | TEXT | Never printed |
| `created_at` | DATETIME | |
| `updated_at` | DATETIME | |

#### `medications` (master drug database)
| Column | Type | Notes |
|--------|------|-------|
| `id` | UUID TEXT PK | |
| `generic_name` | TEXT NOT NULL | e.g. "Quetiapine" |
| `local_brand_names` | TEXT | JSON array: ["Seroquel","Qutipin"] |
| `drug_class` | TEXT | 'antipsychotic' / 'mood_stabiliser' / etc. |
| `typical_dose_range` | TEXT | "25–800 mg" (display hint only) |
| `common_frequencies` | TEXT | JSON: ["Once daily","Twice daily","At night"] |
| `is_controlled` | BOOLEAN | Flags for extra caution |
| `is_custom` | BOOLEAN | Doctor-added drugs |

> The bundled `medications` table ships pre-populated with the Sri Lanka National Formulary drug list plus common psychiatric brands available in Colombo and regional cities.

#### `prescriptions`
| Column | Type | Notes |
|--------|------|-------|
| `id` | UUID TEXT PK | |
| `patient_id` | UUID FK → patients | |
| `session_id` | UUID FK → sessions | Nullable (standalone Rx) |
| `issued_date` | DATE NOT NULL | |
| `language` | TEXT | 'en'/'si'/'ta' |
| `print_count` | INTEGER | 0 = not yet printed |
| `last_printed_at` | DATETIME | |
| `notes` | TEXT | Instructions printed on Rx |
| `is_void` | BOOLEAN | Voided/cancelled |
| `created_at` | DATETIME | |

#### `prescription_items`
| Column | Type | Notes |
|--------|------|-------|
| `id` | UUID TEXT PK | |
| `prescription_id` | UUID FK → prescriptions | |
| `medication_id` | UUID FK → medications | |
| `brand_preference` | TEXT | Which local brand, if stated |
| `dose` | TEXT | "100 mg" |
| `frequency` | TEXT | "Twice daily after meals" |
| `duration_days` | INTEGER | |
| `quantity` | TEXT | "60 tablets" (printed on Rx) |
| `instructions` | TEXT | Additional instructions |
| `sort_order` | INTEGER | Display ordering |

#### `medication_history`
| Column | Type | Notes |
|--------|------|-------|
| `id` | UUID TEXT PK | |
| `patient_id` | UUID FK → patients | |
| `medication_id` | UUID FK → medications | |
| `start_date` | DATE NOT NULL | |
| `end_date` | DATE | Null = currently active |
| `max_dose_reached` | TEXT | Peak dose during this course |
| `reason_for_stopping` | TEXT | 'ineffective'/'side_effect'/'remission'/free text |
| `side_effects_noted` | TEXT | |
| `response_rating` | INTEGER | 1–5 (subjective efficacy) |
| `linked_prescription_id` | UUID | FK → prescriptions (optional) |
| `notes` | TEXT | |

> `medication_history` rows are created automatically when a prescription is issued, and updated (end_date set) when a subsequent prescription omits that drug or the doctor marks it stopped. The doctor can also create/edit history entries manually to record pre-existing medication history.

---

## 4. Security Architecture

### 4.1 Threat Model

| Threat | Mitigation |
|--------|-----------|
| Device stolen / lost | Full-disk encryption (OS-level) verified on startup; SQLCipher encrypted DB; app lock |
| App left open | Auto-lock after configurable idle timeout (default 3 min) |
| Cloud storage breach | Only AES-256-GCM ciphertext ever leaves the device |
| Google employee access | Zero-knowledge encryption; Google cannot decrypt |
| Brute-force PIN | Exponential backoff; wipe after 10 failed attempts (configurable) |
| Malware exfiltration | No network listeners; no remote debug ports; sandboxed OS app container |

### 4.2 Database Encryption (SQLCipher)

```
PIN (user input)
      │
      ▼
Argon2id KDF
  memory: 64 MB
  iterations: 3
  parallelism: 4
      │
      ▼
256-bit database key ──► SQLCipher AES-256-CBC
                               (HMAC-SHA512 page authentication)
```

The derived key is held in memory only while the app is unlocked. It is never written to disk. When the app locks, the key is zeroed from memory and the database connection is closed.

The Argon2id salt is stored in the OS secure enclave / credential store (Keychain on Apple, Windows Credential Manager on Windows). This means the same PIN on a different device cannot unlock a stolen database.

### 4.3 Backup Encryption (Zero-Knowledge)

```
Database export (SQLite dump)
      │
      ▼
Compressed (zstd)
      │
      ▼
AES-256-GCM encryption
  key = Argon2id(backup_passphrase, random_salt)
  random 96-bit nonce per backup
      │
      ▼
Encrypted blob (.mndrcrd extension)
      │
      ▼
Upload to Google Drive
  (/MindRecord/backups/YYYY-MM-DD_HH-MM.mndrcrd)
```

The backup passphrase is separate from the app PIN and is chosen once during setup. It is never sent to Google. Google sees only the encrypted blob and the filename (which contains only a timestamp, no patient data).

### 4.4 Device Encryption Check

On every startup, before showing the lock screen:

- **macOS**: `fdesetup status` → must return `FileVault is On`
- **Windows**: `manage-bde -status C:` → `Protection Status: Protection On`
- **iPadOS**: The OS enforces data protection class `NSFileProtectionComplete` at the app container level. The app verifies this via `UIApplication.isProtectedDataAvailable`

If encryption is not active, the app displays a blocking screen explaining the requirement and refuses to proceed.

### 4.5 App Lock Behaviour

| Event | Action |
|-------|--------|
| App launch | Show lock screen immediately |
| Idle > 3 min (configurable) | Auto-lock |
| App sent to background | Lock after 30 seconds |
| App brought to foreground after lock | Show lock screen; blur content behind it |
| 10 consecutive failed PINs | Erase database key from secure store (data preserved on disk but unrecoverable without restore) |

---

## 5. Offline-First Sync Architecture

### 5.1 Philosophy

The local SQLite database is the single source of truth. Google Drive is a backup target, not a sync peer. There is no "merge" or "conflict resolution" because only one instance of the app runs at a time (the doctor has one laptop and one iPad, not both simultaneously modifying the same patient).

### 5.2 Backup Strategy

**Automatic backup trigger conditions:**
- App is in foreground AND internet is available AND at least one write has occurred since the last backup.
- Backup runs in a background isolate (Flutter `Isolate`) to never block the UI.
- Maximum frequency: one backup per 30 minutes.
- Also triggered manually via Settings → Backup Now.

**Backup rotation on Drive:**
- Keep the most recent 30 daily backups.
- Keep one backup per month indefinitely (monthly anchors).
- Old daily backups beyond 30 are auto-deleted by the app (not by Drive rules).

**Backup verification:**
- After upload, the app downloads the first 256 bytes of the uploaded blob and verifies the magic header + HMAC to confirm the upload was not corrupted.

### 5.3 Restore Flow

1. User opens Settings → Restore from Backup.
2. App lists available `.mndrcrd` files from Google Drive with timestamps.
3. User selects a backup, enters the backup passphrase.
4. App downloads the file, decrypts it (Argon2id + AES-256-GCM), decompresses it.
5. The decrypted database is validated (SQLite integrity check).
6. User is asked: "Replace all local data with this backup?" — requires confirmation.
7. App closes the current database, replaces the file, re-opens with the existing PIN-derived key.
8. All data is now restored.

### 5.4 Cross-Device Use (Laptop ↔ iPad)

Because both devices are the doctor's own:

1. After finishing a session on the laptop, doctor triggers manual backup.
2. On the iPad, doctor triggers "Restore from Backup" and picks the latest backup.
3. iPad is now up to date.

> This is a deliberate manual sync rather than automatic, because psychiatric records must never be partially synchronised — a half-synced medication list could be dangerous.

---

## 6. Prescription Engine

### 6.1 Workflow

```
Session recorded
      │
      ▼
Doctor taps "New Prescription"
      │
      ▼
Prescription Builder screen
  ┌────────────────────────────────┐
  │ [+ Add Medication]             │
  │ Search: "queti" ──► Quetiapine │
  │   Brand: Qutipin               │
  │   Dose: 100 mg                 │
  │   Freq: At night               │
  │   Duration: 30 days            │
  │   Qty: 30 tablets              │
  └────────────────────────────────┘
      │
      ▼
Language selector: [English] [සිංහල] [தமிழ்]
      │
      ▼
[Preview] → PDF rendered on device
      │
      ▼
[Print] → System print dialog (AirPrint on iPad, CUPS on desktop)
      │
      ▼
print_count incremented; medication_history updated
```

### 6.2 Prescription PDF Layout

```
┌────────────────────────────────────────────────────┐
│  [Clinic Logo / Name]          [Date: DD/MM/YYYY]  │
│  Dr. Ruwan Pathirana                               │
│  MBBS, MD (Psychiatry)                             │
│  SLMC Reg. No.: SLMC/12345                         │
│  [Clinic Address]          [Phone]                 │
├────────────────────────────────────────────────────┤
│  Patient: _______________   Age/DOB: ___________   │
│  Ref. No.: PT-0142                                 │
├────────────────────────────────────────────────────┤
│  Rp                                                │
│                                                    │
│  1. Quetiapine (Qutipin) 100 mg                    │
│     At night · 30 days · Qty: 30 tablets           │
│                                                    │
│  2. Sodium Valproate (Valprol CR) 500 mg           │
│     Twice daily after meals · 30 days · 60 tab     │
│                                                    │
│  [Custom instructions / notes]                     │
├────────────────────────────────────────────────────┤
│  Signature: _______________________                │
│  [Footer disclaimer in selected language]          │
└────────────────────────────────────────────────────┘
```

**Trilingual support**: When Tamil or Sinhala is selected, the fixed labels ("Patient:", "Signature:", frequency strings) are rendered in the selected language using the `.arb` localisation files. Drug names remain in English as they appear on packaging.

---

## 7. Medication Timeline View

This is the centrepiece psychiatric feature. It replaces the common paper "drug chart."

### 7.1 Visual Layout

```
                     Jan 2024          Apr 2024        Jul 2024
QUETIAPINE    ████████████████████████████████░░░░░░░░░░░░
              100mg ──────────────► 200mg            Stopped: SE
              
VALPROATE     ░░░░░░░░░░░░░░░░████████████████████████████
                               500mg ──────────────────────►
              
ESCITALOPRAM  ████████░░░░░░░░░
              10mg     Stopped: Remission
```

Each bar represents a `medication_history` row. Colour encodes drug class (antipsychotics in blue, mood stabilisers in green, antidepressants in amber, etc.). Tapping a bar opens a detail card showing the full history entry.

### 7.2 Smart Warnings

The timeline view surfaces passive warnings (not blocking alerts):
- Drug on the list for > 24 months without a review note → amber indicator.
- Two drugs of the same class active simultaneously → blue information indicator.
- `is_controlled = true` drug → a small padlock icon on the bar.

---

## 8. Mental State Exam (MSE) Module

The session form offers two MSE entry modes:

**Structured mode**: Tick-box / short-text fields for the standard MSE domains:
- Appearance & Behaviour
- Speech
- Mood & Affect
- Thought Form / Content
- Perceptions
- Cognition
- Insight & Judgement

**Free-text mode**: A single large text area for doctors who prefer prose.

Both modes store the result as a JSON blob in `sessions.mental_state_exam`. The structured JSON is rendered as formatted text on the session detail view.

---

## 9. Drug Database

### 9.1 Bundled Data

The app ships with a SQLite read-only drug reference table populated from:
- Sri Lanka National Medicines Regulatory Authority (NMRA) formulary
- Common psychiatric brands available at major pharmacies (Colombo, Kandy, Galle)
- WHO Model Formulary psychiatric section

This is a static asset bundled with the app binary, updated with each app release.

### 9.2 Doctor-Added Drugs

The doctor can add custom drugs (e.g., newly imported brands, compounded preparations). These are stored in the main `medications` table with `is_custom = true` and are included in all searches.

### 9.3 Search Algorithm

Drug search uses SQLite FTS5 (Full-Text Search) across `generic_name` and `local_brand_names`. Typing "queti" matches "Quetiapine", "Qutipin", and "Quetiapine Fumarate" instantly.

---

## 10. ICD-10 Diagnosis Module

A bundled ICD-10 reference table (psychiatric chapter F00–F99 in full, plus commonly comorbid chapters) enables:
- Typeahead search by code or description
- Multiple diagnoses per session (primary + secondary)
- Display of full description on printouts

---

## 11. Settings & Configuration

| Setting | Default | Notes |
|---------|---------|-------|
| App PIN | Set at first launch | Minimum 6 digits |
| Biometric unlock | On (if hardware available) | |
| Auto-lock timeout | 3 minutes | |
| Failed PIN wipe threshold | 10 attempts | |
| Auto-backup frequency | 30 minutes | When online |
| Backup retention | 30 daily + monthly | |
| Google account | Linked at setup | OAuth2 PKCE flow |
| Default prescription language | English | |
| Default prescription paper size | A5 | A4 / A5 / Letter |
| Clinic details | Set at first launch | |
| SLMC registration number | Set at first launch | Validated format |

---

## 12. Build & Distribution

### 12.1 macOS

```bash
flutter build macos --release
# Output: build/macos/Build/Products/Release/MindRecord.app
# Package as .dmg using create-dmg
# Submit to Apple notarisation service (required for distribution outside MAS)
```

### 12.2 Windows

```bash
flutter build windows --release
# Output: build/windows/x64/runner/Release/
# Package as MSIX with Microsoft's MSIX Packaging Tool
# Self-sign with a self-signed cert (doctor installs cert on his own machine)
```

### 12.3 iPadOS

```bash
flutter build ipa --release
# Submit to App Store (required for iPad distribution)
# Alternatively: Ad Hoc distribution via Apple Configurator to the doctor's own iPad
```

> **Ad Hoc option**: For a solo user who doesn't want App Store review, Apple's "Ad Hoc" distribution allows installing directly on up to 100 registered devices. This avoids App Store review but requires annual renewal.

---

## 13. Key Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `drift` | ^2.x | SQLite ORM with code generation |
| `drift_sqflite` / `sqlite3_flutter_libs` | latest | Platform SQLite3 |
| `sqlcipher_flutter_libs` | latest | SQLCipher encrypted SQLite |
| `riverpod` | ^2.x | State management + dependency injection |
| `go_router` | ^14.x | Declarative routing |
| `pdf` | ^3.x | PDF generation (prescription layout) |
| `printing` | ^5.x | Print dialog + AirPrint bridge |
| `local_auth` | ^2.x | Biometric authentication |
| `flutter_secure_storage` | ^9.x | OS secure enclave key storage |
| `cryptography` | ^2.x | AES-256-GCM, Argon2id |
| `google_sign_in` | ^6.x | OAuth2 PKCE for Drive |
| `googleapis` | ^13.x | Google Drive API v3 |
| `connectivity_plus` | ^6.x | Network state detection |
| `flutter_localizations` | SDK | i18n scaffolding |
| `intl` | ^0.19.x | ARB message formatting, date localisation |
| `icloud_storage` *(excluded)* | — | Explicitly not used |

---

## 14. First-Run Setup Wizard

On first launch:

1. **Welcome** — brief explanation of offline-first and zero-knowledge backup.
2. **Device encryption check** — if the OS is not encrypted, show instructions and refuse to continue.
3. **Doctor profile** — name, SLMC number, qualifications, clinic details.
4. **Set PIN** — 6-digit minimum, confirm.
5. **Enable biometric** — optional.
6. **Set backup passphrase** — separate from PIN; stored nowhere by the app.
7. **Connect Google Drive** — OAuth2 login; the app requests only `drive.appdata` scope (private app folder, invisible to other apps and the Drive UI).
8. **Done** — app unlocks into the main patient list.

---

## 15. Data Integrity Safeguards

- **SQLite WAL mode**: Write-Ahead Logging ensures the database is never left in a corrupted state if power is lost during a write.
- **Drift transactions**: All multi-table writes (e.g., saving a session + creating a prescription + updating medication history) are wrapped in a single SQLite transaction. Either all succeed or none do.
- **Backup integrity check**: Every backup blob is verified post-upload (see §5.2).
- **App-level soft deletes**: Patients and sessions are never hard-deleted (`is_archived` flag). Hard delete requires explicit confirmation and only removes a patient completely if they have no sessions (i.e., were created by mistake).

---

## 16. Privacy Considerations (Sri Lanka PDPA)

The Personal Data Protection Act (PDPA) of Sri Lanka (Act No. 9 of 2022) came into force in 2023 and applies to health data. The system is designed to be compliant:

- **Lawful basis**: The doctor is the data controller treating their own patients; consent is implied by the therapeutic relationship and documented in session notes.
- **Data minimisation**: No data is collected beyond what is clinically necessary.
- **Data subject rights**: Patients can request their records; the doctor can export a patient's full record as a PDF from the patient detail screen.
- **Data localisation**: All data remains on the doctor's own devices. No processing occurs outside Sri Lanka.
- **Breach notification**: If the device is lost, the zero-knowledge backup and SQLCipher-encrypted local database mean patient data was not exposed (encrypted at rest). The doctor should still notify the PDPA authority as a precaution.

---

## 17. Phased Development Roadmap

### Phase 1 — Core (Months 1–3)
- [ ] Flutter project setup, flavours (dev/prod), CI
- [ ] SQLCipher database with Drift schema
- [ ] Device encryption check
- [ ] PIN + biometric lock screen
- [ ] Doctor profile setup wizard
- [ ] Patient CRUD (create, read, update, archive)
- [ ] Session CRUD with free-text MSE
- [ ] Basic prescription builder + PDF generation (English only)
- [ ] Print / AirPrint integration

### Phase 2 — Psychiatric Features (Months 4–5)
- [ ] Structured MSE form
- [ ] Medication timeline view
- [ ] Medication history tracking (auto + manual)
- [ ] Drug database with FTS5 search (Sri Lanka formulary)
- [ ] ICD-10 diagnosis typeahead
- [ ] Trilingual prescription output (Sinhala + Tamil)
- [ ] Smart warnings on medication timeline

### Phase 3 — Backup & Polish (Month 6)
- [ ] Google Drive OAuth2 integration
- [ ] Zero-knowledge backup (encrypt + upload)
- [ ] Restore flow
- [ ] Backup rotation logic
- [ ] Settings screen
- [ ] Export patient record to PDF
- [ ] First-run setup wizard
- [ ] UI polish, accessibility, dark mode

### Phase 4 — Hardening (Month 7)
- [ ] Penetration test (local attack surface)
- [ ] PDPA compliance review
- [ ] Performance profiling on low-end Windows laptop
- [ ] App Store / notarisation submission
- [ ] Doctor UAT and feedback iteration

---

## 18. Open Questions for Doctor Sign-Off

Before development begins, the following decisions should be confirmed with the doctor:

1. **Backup passphrase recovery**: If the doctor forgets the backup passphrase, backups are permanently unrecoverable. Should we add a "hint" field (stored locally, never in cloud), or is the doctor comfortable with no recovery option?
2. **iPad sync model**: Is manual sync acceptable, or is there a workflow where the doctor wants to switch devices mid-day (e.g., see a patient on the laptop at the clinic, then review on the iPad at home)?
3. **Signature on prescriptions**: The PDF has a blank signature line. Does the doctor want an option to embed a scanned signature image for completeness, with the understanding that the printed copy is still hand-signed?
4. **Prescription paper size**: A5 is standard for Sri Lankan pharmacy prescriptions. Confirm this is correct or if A4 letterhead is preferred.
5. **SLMC format**: Confirm the exact format of the registration number as it should appear on the prescription (e.g., "SLMC Reg. No.: 12345" or another style).
6. **Controlled drug handling**: Does the doctor prescribe controlled substances (e.g., benzodiazepines under Special License)? If so, a separate controlled drugs register view may be required.
7. **App Store vs. Ad Hoc (iPad)**: App Store review can take 2–4 weeks and requires annual fees. Ad Hoc distribution is immediate but requires the doctor's device UDID at build time.

---

*Document version 1.0 — for internal planning only. Patient data never flows through this document.*
