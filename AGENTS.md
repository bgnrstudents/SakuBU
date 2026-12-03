# SakuBU Coding Rules
- Referensi utama spesifikasi fitur dan skema database ada di `docs/PRD_SakuBU.md`.
- Gunakan arsitektur Feature-First Clean Architecture (`lib/core/`, `lib/features/`).
- SEMUA nominal uang Rupiah wajib menggunakan tipe data `int` (JANGAN pernah pakai `double`).
- SEMUA perubahan saldo wallet, monthly drip, pelunasan internal debt, dan cycle sweep wajib dibungkus dalam `db.transaction()` milik Drift.
- Jangan langsung membuat seluruh aplikasi sekaligus; kerjakan hanya bagian yang diminta pada prompt saat ini.