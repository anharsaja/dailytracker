# 📱 Daily Tracker

> A modern offline daily activity tracker built with Flutter.

---

# 🎯 Project Goal

Offline Agenda adalah aplikasi untuk mencatat aktivitas harian, membangun kebiasaan baik, mengurangi kebiasaan buruk, serta memonitor perkembangan diri melalui sistem poin.

Seluruh data akan disimpan **secara offline** sehingga aplikasi tetap dapat digunakan tanpa koneksi internet.

---

# ✨ Features

## Daily Activities

* Tambah aktivitas
* Edit aktivitas
* Hapus aktivitas
* Checklist aktivitas
* Progress harian

## Habit Tracking

* Positive Activities
* Negative Activities
* Point System

## Statistics *(Coming Soon)*

* Daily Progress
* Weekly Report
* Monthly Report
* Pie Chart

## Offline Storage *(Coming Soon)*

* SQLite (Drift)

## Notifications *(Coming Soon)*

* Daily Reminder
* Prayer Reminder

---

# 🛠 Tech Stack

* Flutter
* Dart

### Upcoming

* Drift (SQLite)
* flutter_local_notifications

---

# 📂 Project Structure

```text
lib/
│
├── dialogs/
│
├── models/
│
├── pages/
│
├── widgets/
│
└── main.dart
```

---

# 🚀 Roadmap

## Version 0.1 — Foundation

* [x] Flutter Project Setup
* [x] Home Page
* [x] Activity Model
* [x] Dashboard UI
* [x] Dummy Data

---

## Version 0.2 — CRUD (Without Database)

### Activity

* [x] Add Activity
* [x] Edit Activity
* [x] Delete Activity
* [x] Checklist Activity

### Dashboard

* [x] Progress Indicator
* [x] Positive Activities
* [x] Negative Activities

### Validation

* [x] Form Validation

### User Experience

* [x] Empty State
* [x] Snackbar

---

## Version 0.3 — Offline Database

### SQLite (Drift)

* [ ] Install Drift
* [ ] Configure Database
* [ ] Create Activities Table
* [ ] Insert Activity
* [ ] Update Activity
* [ ] Delete Activity
* [ ] Load Activities
* [ ] Replace Dummy List with Database

---

## Version 0.4 — Statistics

* [ ] Statistics Page
* [ ] Daily Report
* [ ] Weekly Report
* [ ] Monthly Report
* [ ] Pie Chart
* [ ] Progress History

---

## Version 0.5 — Reminder

* [ ] Daily Reminder
* [ ] Prayer Reminder
* [ ] Notification Permission

---

## Version 1.0 — Production Ready

* [ ] Export Data
* [ ] Backup & Restore
* [ ] Dark Mode
* [ ] Android Release
* [ ] Windows Release

---

# 📖 Learning Progress

## Flutter Fundamentals

* [x] StatelessWidget
* [x] StatefulWidget
* [x] Scaffold
* [x] AppBar
* [x] ListView
* [x] ListTile
* [x] Checkbox
* [x] FloatingActionButton
* [x] Dialog
* [x] AlertDialog
* [x] Navigation.pop()
* [x] setState()
* [x] Form
* [x] TextFormField
* [x] Validation

### Next

* [ ] SQLite (Drift)
* [ ] Repository Pattern
* [ ] State Management
* [ ] Local Notification

---

# 📌 Development Rules

1. Satu sprint hanya memiliki satu tujuan.
2. Maksimal tiga file berubah dalam satu sprint.
3. Tidak mengubah arsitektur di tengah sprint.
4. Setiap sprint harus dapat dijalankan (`flutter run`).
5. Sebelum lanjut sprint berikutnya:

   * `flutter analyze`
   * 0 Error
6. Commit Git setiap sprint selesai.

---

# 📅 Current Progress

**Current Version**

> ✅ Version 0.2

**Current Sprint**

> ✅ Sprint 2.8 — Snackbar

**Next Sprint**

> 🚀 Version 0.3 — SQLite (Drift)

---

# 📚 Notes

Project ini dibuat sebagai media belajar Flutter dari dasar hingga aplikasi production-ready.

Fokus utama proyek bukan hanya menyelesaikan aplikasi, tetapi memahami setiap konsep Flutter secara bertahap tanpa melompati fondasi.

Setiap sesi belajar akan mengacu pada README ini agar roadmap tetap konsisten dan tidak keluar dari rencana yang telah disepakati.
