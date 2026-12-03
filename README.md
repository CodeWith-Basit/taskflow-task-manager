<div align="center">

<img src="assets/images/taskflow_logo.jpg" alt="TaskFlow Logo" width="120" style="border-radius: 24px;" />

# TaskFlow — Smart Task Manager

**Organize your day, effortlessly.**

A modern, real-time task management mobile app built with **Flutter** & **Firebase**, featuring Cloud Firestore sync, smart multi-filtering, calendar date highlights, and instant completion celebrations.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%26%20Firestore-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com/)

</div>

---

## 🎬 Product Showcase (Auto-Looping Preview)

<div align="center">

[![TaskFlow Product Showcase](brag-output/brag-preview.gif)](https://github.com/CodeWith-Basit/taskflow-task-manager/blob/main/brag-output/brag.mp4)

*Click the looping preview above to watch the full **1080p HD** showcase with audio ([`brag-output/brag.mp4`](brag-output/brag.mp4)).*

</div>

---

## 📸 App Screenshots

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="docs/screenshots/screen-1.png" width="190" alt="TaskFlow Screen 1" /></td>
      <td align="center"><img src="docs/screenshots/screen-2.png" width="190" alt="TaskFlow Screen 2" /></td>
      <td align="center"><img src="docs/screenshots/screen-3.png" width="190" alt="TaskFlow Screen 3" /></td>
      <td align="center"><img src="docs/screenshots/screen-4.png" width="190" alt="TaskFlow Screen 4" /></td>
    </tr>
  </table>
</div>

---

## 📱 All Screens Overview

| Screen | File | Highlights |
| :--- | :--- | :--- |
| **Animated Splash** | `lib/Screens/splash_screen.dart` | Branded logo reveal with fade, scale, glow pulse, and auto-auth routing |
| **Onboarding** | `lib/Screens/onboarding_screen.dart` | Clean introductory flow for first-time users |
| **Sign In & Sign Up** | `lib/Screens/login_screen.dart`, `signup_screen.dart` | Firebase Auth login & registration with Welcome Back popup (5s auto-timer) |
| **Home Dashboard** | `lib/Screens/home_screen.dart` | Dynamic greeting, live Daily Progress Card, task summary counters, and first-time Empty State |
| **My Tasks & Search** | `lib/Screens/task_Screen.dart` | Real-time Firestore task list, instant search, category chips, checkboxes, and confetti celebration |
| **Filter Tasks** | `lib/Screens/filter_tasks_screen.dart` | Multi-filter by Status, Priority, Category, Due Date, and Sort Order with live matching count |
| **Add Task** | `lib/Screens/add_task_Screen.dart` | Create tasks with Due Date/Time pickers, Priority Level, Category, and *"Added to Your Flow 🚀"* dialog |
| **Task Details** | `lib/Screens/task_detail_screen.dart` | Full task overview, metadata grid, one-tap completion with celebration overlay, and delete confirmation |
| **Edit Task** | `lib/Screens/edit_task_screen.dart` | Update task title, notes, schedule, priority, and category in Firestore with *"Changes Saved!"* popup |
| **Calendar** | `lib/Screens/calender_Screen.dart` | Monthly `table_calendar` with purple dot indicators on scheduled task dates |
| **Profile & Settings** | `lib/Screens/profile_screen.dart` | User profile header, productivity stats, preferences, and Cloud Active logout confirmation popup |

---

## ✨ Key Features

- **Firebase Authentication & Per-User Cloud Firestore:** Every user's profile (`users/{uid}`) and tasks (`users/{uid}/tasks/{taskId}`) sync in real time with per-user Firestore Security Rules.
- **Instant Completion Celebrations:** Checking off a task triggers a non-blocking Lottie confetti animation and a sliding **Task Completed! 🎉** card with instant **Undo**.
- **Smart Multi-Filter & Sorting:** Filter tasks by status, priority, category, or due date (`Today`, `Tomorrow`, `This Week`, `Overdue`) and sort by earliest due date, recent, or priority.
- **Custom Notched Bottom Navigation:** Center-docked Floating Action Button (`+`) with `CircularNotchedRectangle`, dynamic `CustomAppBar`, and back-button tab history (`PopScope`).

---

## 🚀 Getting Started

```bash
# 1. Clone the repository
git clone https://github.com/CodeWith-Basit/taskflow-task-manager.git
cd taskflow-task-manager

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

---

## 👨‍💻 Author

<div align="center">

**Built with ❤️ by Abdul Basit**

[![GitHub](https://img.shields.io/badge/GitHub-CodeWith--Basit-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/CodeWith-Basit)

</div>
