# Product Requirements Document (PRD): SakuBU
**Version:** 1.0 (MVP Full Release)  
**Platform:** Mobile (Android & iOS via Flutter)  
**Architecture:** 100% Offline-First (Local SQLite)  
**Target Audience:** Mahasiswa Penerima Beasiswa Unggulan (BU) & Mahasiswa Umum  

---

## 1. Product Overview & Core Philosophy
**SakuBU** is a 100% offline, gamified personal finance management (PFM) mobile app tailored for scholarship students who receive lump-sum disbursements per semester/year (e.g., Beasiswa Unggulan: Rp2.000.000/month disbursed per 6 months + Rp900.000/semester book allowance) with irregular disbursement dates.

### Design & Engineering Principles
1. **Sub-3-Second Frictionless Input:** The app opens directly into a numeric keypad (`Launch-to-Input`) so logging a transaction takes 1–2 taps.
2. **Psychological Fund Isolation:** Large lump-sum balances and savings are locked away from daily spending views so the user only sees their true **Dynamic Daily Safe-to-Spend** limit.
3. **Casual Gamification Without Bloat:** Uses a *Streak Anti-Boncos*, *Kartu Kebal* (Streak Freeze), dynamic mood states, offline badges, and a *Trust Score* (receipt verification) to keep users honest and consistent without slowing down input speed.
4. **Zero-Server Data Safety:** Relies on ACID-compliant local SQLite transactions, automatic WebP image compression (~50 KB/receipt), and native OS share-sheet backups (WhatsApp/Telegram/Files).

---

## 2. Tech Stack & Recommended Flutter Packages
* **Framework:** Flutter (Dart, latest stable SDK)
* **Architecture:** Feature-First Clean Architecture (`data/`, `domain/`, `presentation/`)
* **State Management:** `flutter_riverpod` (with `riverpod_annotation` / `Notifier`)
* **Local Database:** `drift` + `sqlite3_flutter_libs` (SQLite with strict ACID transactions)
* **Image & Receipt Handling:** `flutter_image_compress`, `image_picker`, `receive_sharing_intent`, `path_provider`
* **Export & Backup:** `pdf`, `printing`, `share_plus`, `file_picker`
* **UI & Utilities:** `intl` (Indonesian Rupiah formatting & dates), `google_fonts` (`Plus Jakarta Sans` / `Inter`), `lucide_icons`

---

## 3. Database Schema (SQLite via `Drift`)
All balance mutations, monthly drips, internal debt settlements, and end-of-cycle sweeps **MUST** execute inside atomic `db.transaction()` blocks.

### Table 1: `master_vaults`
Stores the lump-sum scholarship living allowance and manages semester/annual rationing.
| Column | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key, Auto-increment |
| `name` | `TEXT` | Default: `'Brankas Beasiswa'` |
| `total_amount` | `INTEGER` | Stored in Rupiah (no floats), e.g., `12000000` |
| `remaining_amount` | `INTEGER` | Undisbursed balance remaining in vault |
| `total_months` | `INTEGER` | e.g., `6` or `12` |
| `remaining_months` | `INTEGER` | Decrements on each monthly drip |
| `dorm_cost` | `INTEGER` | Default `0` |
| `dorm_scheme` | `TEXT` | Enum: `'NONE'`, `'LUMP_SUM'`, `'MONTHLY'` |
| `split_operational_pct` | `INTEGER` | Default `55` |
| `split_reward_pct` | `INTEGER` | Default `10` |
| `split_savings_pct` | `INTEGER` | Default `35` (Sum of 3 splits must equal `100`) |
| `created_at` | `DATETIME` | Timestamp |

### Table 2: `monthly_cycles`
Represents an active monthly budget period (default 30 days, extendable via *Stretch Mode*).
| Column | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key, Auto-increment |
| `vault_id` | `INTEGER` | Foreign Key -> `master_vaults.id` |
| `start_date` | `DATETIME` | Cycle start date |
| `end_date` | `DATETIME` | Cycle target end date (modifiable via *Stretch Mode*) |
| `gross_drip_amount` | `INTEGER` | Amount pulled from `master_vaults` |
| `net_allocated_amount` | `INTEGER` | Amount after `MONTHLY` dorm deduction & `internal_debts` repayment |
| `streak_freeze_available` | `INTEGER` | Default `1` (resets to `1` every new cycle) |
| `status` | `TEXT` | Enum: `'ACTIVE'`, `'CLOSED'` |

### Table 3: `wallets`
Isolates user funds into 4 distinct buckets.
| Column | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key, Auto-increment |
| `type` | `TEXT` | Unique Enum: `'OPERATIONAL'`, `'SELF_REWARD'`, `'SAVINGS'`, `'ACADEMIC'` |
| `initial_cycle_amount` | `INTEGER` | Starting balance for current cycle (for `OPERATIONAL` & `SELF_REWARD`) |
| `current_balance` | `INTEGER` | Live available balance in Rupiah |
| `updated_at` | `DATETIME` | Last mutation timestamp |

### Table 4: `transactions`
Immutable ledger of all expenses, drips, sweeps, and internal transfers.
| Column | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key, Auto-increment |
| `wallet_id` | `INTEGER` | Foreign Key -> `wallets.id` |
| `cycle_id` | `INTEGER` | Foreign Key -> `monthly_cycles.id` (nullable for initial Academic setup) |
| `amount` | `INTEGER` | Positive integer in Rupiah |
| `type` | `TEXT` | Enum: `'EXPENSE'`, `'DRIP'`, `'SWEEP'`, `'DEBT_BORROW'`, `'DEBT_REPAY'` |
| `category_tag` | `TEXT` | e.g., `'Makan'`, `'Kopi'`, `'Transport'`, `'Buku/Modul'`, `'Print/ATK'`, `'Kuota/Internet'`, `'Tools/Lisensi'` |
| `note` | `TEXT` | Optional short description |
| `verification_status` | `TEXT` | Enum: `'VERIFIED'` (has image), `'UNVERIFIED'` (no image) |
| `receipt_path` | `TEXT` | Nullable relative path to compressed `.webp` file in app storage |
| `created_at` | `DATETIME` | Exact transaction timestamp |

### Table 5: `internal_debts`
Tracks emergency loans borrowed from `SAVINGS` into `OPERATIONAL` to be auto-repaid next cycle.
| Column | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key, Auto-increment |
| `borrowed_in_cycle_id` | `INTEGER` | Foreign Key -> `monthly_cycles.id` |
| `amount` | `INTEGER` | Borrowed amount in Rupiah |
| `status` | `TEXT` | Enum: `'UNPAID'`, `'PAID'` |
| `created_at` | `DATETIME` | Timestamp |
| `paid_at` | `DATETIME` | Nullable timestamp |

### Table 6: `daily_logs`
Tracks daily spending adherence for the *Streak Anti-Boncos* and *Kartu Kebal* engine.
| Column | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key, Auto-increment |
| `cycle_id` | `INTEGER` | Foreign Key -> `monthly_cycles.id` |
| `log_date` | `TEXT` | ISO Date string `YYYY-MM-DD` (Unique index) |
| `total_operational_spent` | `INTEGER` | Sum of `OPERATIONAL` expenses on `log_date` |
| `daily_limit_snapshot` | `INTEGER` | Calculated Safe-to-Spend limit at start of `log_date` |
| `status` | `TEXT` | Enum: `'PENDING'`, `'SAFE'`, `'NO_SPEND'`, `'FROZEN'`, `'OVERBUDGET'` |

### Table 7: `app_stats`
Single-row table (`id = 1`) storing persistent gamification state and rollover checkpoints.
| Column | Type | Constraints / Notes |
| :--- | :--- | :--- |
| `id` | `INTEGER` | Primary Key, fixed `1` |
| `current_streak` | `INTEGER` | Default `0` |
| `longest_streak` | `INTEGER` | Default `0` |
| `last_evaluated_date` | `TEXT` | ISO Date string `YYYY-MM-DD` (tracks daily rollover check) |

---

## 4. Core Business Logic & Formulas

### 4.1 Onboarding & Initial Setup
1. **Preset Selector & Initial Seeding:**
   * **Preset Beasiswa Unggulan (1-Tap):** Living allowance = `Rp12.000.000` (`6` months @ `Rp2.000.000/mo`) + Academic Wallet (`ACADEMIC`) = `Rp900.000`.
   * **Custom Mode:** User inputs custom lump-sum amount, duration in months, and initial Academic/Book balance.
   * **Mandatory Initialization:** On confirmation, atomically seed all 4 rows in `wallets` (`OPERATIONAL`, `SELF_REWARD`, `SAVINGS`, `ACADEMIC`) and row `id = 1` in `app_stats` (`current_streak = 0`, `longest_streak = 0`, `last_evaluated_date = today`) before executing Cycle 1 drip.
2. **Dorm/Kos Commitment (`dorm_scheme`):**
   * `NONE`: No deduction.
   * `LUMP_SUM`: Deduct `dorm_cost` immediately from `master_vaults.remaining_amount` before triggering Cycle 1 drip.
   * `MONTHLY`: Deduct `dorm_cost` every time a monthly drip executes.
3. **Auto-Split Sliders:** Default `55%` Operational, `10%` Self-Reward, `35%` Savings. Live preview shows exact Rupiah amounts and estimated daily safe-to-spend.

### 4.2 Monthly Drip & Auto-Split Pipeline (`executeMonthlyDrip()`)
Triggered automatically on Cycle 1 creation, when `now > active_cycle.end_date`, or manually via *"Cairkan Jatah Bulan Berikutnya"*:
1. **End-of-Cycle Sweep:** If closing an existing cycle and `OPERATIONAL.current_balance > 0`, transfer 100% of remaining `OPERATIONAL` balance to `SAVINGS` (`type = 'SWEEP'`).
2. **Calculate Gross Drip:** `gross_drip = (remaining_months == 1) ? remaining_amount : (remaining_amount ~/ remaining_months)`. Subtract `gross_drip` from `master_vaults.remaining_amount` and decrement `remaining_months`.
3. **Deduct Monthly Dorm:** If `dorm_scheme == 'MONTHLY'`, `after_dorm = max(0, gross_drip - dorm_cost)`.
4. **Auto-Repay Internal Debts:** Query all `internal_debts` where `status == 'UNPAID'`. Sum total debt `D`. Deduct `min(after_dorm, D)` from `after_dorm`, credit it to `SAVINGS` (`type = 'DEBT_REPAY'`), and mark debts `PAID`.
5. **Auto-Split Net Funds:**
   * `op_share = (net_funds * split_operational_pct) ~/ 100`
   * `reward_share = (net_funds * split_reward_pct) ~/ 100`
   * `savings_share = net_funds - op_share - reward_share` (ensures zero rounding loss)
   * Set `OPERATIONAL.current_balance = op_share`, `SELF_REWARD.current_balance += reward_share`, `SAVINGS.current_balance += savings_share`.
6. **Create New Cycle:** Insert `monthly_cycles` (`start_date = now`, `end_date = now + 30 days`, `streak_freeze_available = 1`, `status = 'ACTIVE'`).

### 4.3 Dynamic Daily Safe-to-Spend Formula
Calculated dynamically in real time:
```dart
int remainingDays = max(1, activeCycle.endDate.difference(todayDateOnly).inDays + 1);
int safeToSpendToday = operationalWallet.currentBalance ~/ remainingDays;
```
* **Crucial Isolation Rule:** Expenses logged under `SELF_REWARD` or `ACADEMIC` **MUST NOT** deduct from `OPERATIONAL` and **MUST NOT** count toward `daily_logs.total_operational_spent`.

### 4.4 Stretch Mode (Delayed Disbursement Protection)
In the `Brankas Induk` view, provide a **"Perpanjang Durasi (+Hari)"** button (e.g., `+7`, `+14`, `+30` days):
* Extends `activeCycle.endDate` by `N` days.
* Immediately recalculates `safeToSpendToday` across the new `remainingDays` so the user's remaining balance stretches safely until the delayed scholarship arrives.

### 4.5 Internal Debt Flow ("Pinjam Tabungan")
When `OPERATIONAL.current_balance` is insufficient for an essential expense:
* User taps **"Pinjam dari Tabungan"** -> enters `borrow_amount` (capped at `SAVINGS.current_balance`).
* Atomically deducts `borrow_amount` from `SAVINGS`, adds `borrow_amount` to `OPERATIONAL`, and inserts an `UNPAID` row into `internal_debts`.

### 4.6 Gamification Engine: Streak, Kartu Kebal & Trust Score
* **Daily Rollover Evaluation (`evaluatePastDays()`):** Runs on app startup for any dates between `app_stats.last_evaluated_date` and `yesterday`:
  * If `daily_logs.status == 'NO_SPEND'` OR (`total_operational_spent > 0 && total_operational_spent <= daily_limit_snapshot`): mark `'SAFE'`, increment `app_stats.current_streak += 1` (update `longest_streak` if exceeded).
  * If `total_operational_spent > daily_limit_snapshot` OR (`total_operational_spent == 0 && status != 'NO_SPEND'`):
    * Check `activeCycle.streak_freeze_available > 0`.
    * If true: decrement `streak_freeze_available` to `0`, mark day `'FROZEN'`, **preserve `app_stats.current_streak`**.
    * If false: mark `'OVERBUDGET'`, reset `app_stats.current_streak = 0`.
  * Update `app_stats.last_evaluated_date` to `yesterday`.
* **1-Tap "Nol Jajan Hari Ini":** Visible on Home Screen only if today's `total_operational_spent == 0` and today's status is not yet `'NO_SPEND'`. Tapping sets today's `daily_logs.status = 'NO_SPEND'`, immediately increments `app_stats.current_streak += 1`, and triggers a celebratory toast/animation.
* **Dynamic Mood States (Home Screen Card):**
  * `remainingTodayRatio = (safeToSpendToday - todaySpent) / safeToSpendToday`
  * `> 0.60`: **Sultan Santai** (Emerald Green)
  * `0.20 – 0.60`: **Aman Terkendali** (Teal / Sky Blue)
  * `0.01 – 0.19`: **Waspada Akhir Bulan** (Warm Amber)
  * `<= 0.00`: **Darurat Mie Instan** (Coral Red)
* **Trust Score (Skor Akuntabilitas):**
  * Formula: `(Count of transactions where (amount >= 50000 OR wallet == ACADEMIC) AND verification_status == 'VERIFIED') / (Total count of transactions where (amount >= 50000 OR wallet == ACADEMIC)) * 100`. Default `100%` if count is `0`.
* **Offline Badges (`🏆`):**
  1. `Anti-Bocos 7 Hari`: Reach `app_stats.longest_streak >= 7`.
  2. `Tangan Besi`: Complete a `monthly_cycle` with `0` rows in `internal_debts`.
  3. `Akuntan Teladan`: Maintain `Trust Score == 100%` with at least 5 high-value/academic transactions.
  4. `Surplus Master`: Sweep `>= Rp100.000` from `OPERATIONAL` to `SAVINGS` at cycle end.

---

## 5. UI/UX & Screen Specifications

### Visual Theme
* **Style:** Clean Casual Gamification—high-contrast typography, rounded cards (`16px` radius), soft elevation, vibrant semantic colors (`#10B981` Emerald, `#F59E0B` Amber, `#EF4444` Coral, `#F8FAFC` Slate-50 background).

### Screen Flow & Components
1. **Onboarding Flow (First Launch Only):**
   * Welcome -> Preset BU vs. Custom -> Kos/Dorm Setup -> Auto-Split Sliders -> Confirm & Initialize Vault.
2. **Launch-to-Input Bottom Sheet (Default App Entry):**
   * Opens automatically when the app launches (can be dismissed downward to view Home Screen).
   * Custom large numeric keypad (`0-9`, `000`, backspace) auto-focused.
   * Default selected wallet: `OPERATIONAL` (pill selector at top for `Operasional`, `Self-Reward`, `Akademik`).
   * **Context-Aware Default Tag:** `05:00–10:59` -> `Sarapan`, `11:00–14:59` -> `Makan Siang`, `15:00–21:59` -> `Makan Malam/Jajan`, `22:00–04:59` -> `Lainnya`.
   * **Quick-Preset Chips:** Horizontal scrollable chips above numpad (`Makan Rp15.000`, `Kopi Rp10.000`, `Bensin Rp20.000`, `Print Rp5.000`). Tapping saves immediately and shows a 3-second `"Tersimpan • Batalkan (Undo)"` snackbar.
   * **Smart Proof Prompt:** If `amount >= 50000` OR `wallet == ACADEMIC`, highlight the `"Lampirkan Bukti SS/Struk"` button. Skipping saves with `verification_status = 'UNVERIFIED'`.
3. **Home Screen (Zero-Distraction Dashboard):**
   * **Top Bar:** App title `SakuBU` + `🔥 {streak}` pill + `🛡️ {freeze}/1` pill + `+ Catat` button.
   * **Hero Mood Card:** Dynamic mood badge, **Batas Aman Hari Ini** (large bold Rupiah), and progress bar of today's safe limit.
   * **Secondary Stat Row:** **Sisa Operasional Bulan Ini** + `{remainingDays} hari lagi`.
   * **Conditional CTA:** Full-width button **"✨ Nol Jajan Hari Ini (+1 Streak)"** (shown when `todayOperationalSpent == 0` and not checked in).
   * **Recent Transactions List:** Compact list showing category icon, amount, wallet pill, and `✓ Bukti SS` (green) or `! Tanpa Bukti` (amber) badge. Tapping a verified item opens the full-screen receipt viewer.
4. **Tab 2: Brankas & Kantong (Vaults & Wallets):**
   * Global privacy toggle (`Mata Tertutup` `Rp ••••••` by default) to prevent psychological overspending.
   * **Brankas Induk Card:** Shows remaining semester funds, remaining months, next drip date, and **"Perpanjang Durasi (+Hari)"** button.
   * **4 Wallet Cards:** `Operasional`, `Self-Reward`, `Tabungan`, and `Akademik` (with tag breakdown filter). Includes **"Pinjam dari Tabungan"** action button.
5. **Tab 3: Rekap, Gamifikasi & Backup:**
   * **Trust Score Gauge** + **Offline Badges Grid** (locked/unlocked states).
   * **Shareable Recap Card Generator:** Renders a stylized 9:16 card (`RepaintBoundary` -> PNG) showing monthly savings %, streak record, and mood status, shared via `share_plus`.
   * **Export Laporan Akademik (PDF):** Generates a formatted PDF of all `ACADEMIC` transactions, embedding compressed receipt thumbnails and clearly marking `[Tanpa Bukti]` items.
   * **Local Backup & Restore:**
     * Auto-exports `sakubu_backup_YYYYMMDD.json` to local app documents (rotating max 5 backups) on every new transaction.
     * Date-28 monthly reminder banner: *"Waktunya amankan data bulan ini"* with 1-tap **"Kirim Backup (WA / Telegram / Drive)"** button.
     * **"Restore dari File Backup"** button with validation schema check.

---

## 6. Image Compression & OS Share Intent Spec
1. **WebP Compression Pipeline:**
   * Whenever a receipt/screenshot is picked or shared, resize to `minWidth: 800, minHeight: 800` (maintaining aspect ratio) and compress using `FlutterImageCompress.compressAndGetFile` with `format: CompressFormat.webp, quality: 60`.
   * Save output to `${appDocDir.path}/receipts/rcp_${timestamp}.webp` (target size: `30–70 KB`).
2. **Share-to-SakuBU (`receive_sharing_intent`):**
   * Configure Android `AndroidManifest.xml` (`ACTION_SEND` for `image/*`) and iOS `Info.plist` (`CFBundleDocumentTypes`).
   * When an image is shared from an e-Wallet/m-Banking app into SakuBU, open `LaunchToInputBottomSheet` immediately with the compressed image pre-attached and `verification_status` set to `VERIFIED`.

---

## 7. Implementation Roadmap for AI Coding Agent
Execute development sequentially across 3 milestones:
* **Milestone 1 (Core Ledger & Database):** Set up Flutter project structure, configure `Drift` SQLite tables (including `app_stats`), implement `executeMonthlyDrip()`, `safeToSpendToday` calculator, `Stretch Mode`, and Onboarding flow (with initial 4-wallet & `app_stats` seeding). Write unit tests for all arithmetic & ACID transactions.
* **Milestone 2 (Input Speed, Internal Debt & Receipt Pipeline):** Build `LaunchToInputBottomSheet`, Quick-Preset Chips with 3s Undo, `Pinjam dari Tabungan` flow, `flutter_image_compress` WebP storage, and `receive_sharing_intent` handler.
* **Milestone 3 (Gamification, PDF & Backup):** Implement `evaluatePastDays()` streak/freeze engine, `Nol Jajan Hari Ini` button, Dynamic Mood Card, Trust Score, Offline Badges, Shareable Recap Card PNG generator, Academic PDF exporter, and JSON Backup/Restore.