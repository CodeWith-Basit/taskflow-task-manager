# TaskFlow — Smart Task Manager App

**TaskFlow** is a modern, clean, and real-time task management mobile application built with **Flutter** and **Firebase**. It helps you organize daily tasks, track completion progress, filter by priority and category, schedule due dates on an interactive calendar, and celebrate every finished task.

---

## 🎬 Product Showcase Video

[![TaskFlow Product Showcase](brag-output/brag.jpg)](https://github.com/CodeWith-Basit/taskflow-task-manager/blob/main/brag-output/brag.mp4)

> Click the preview above or open [`brag-output/brag.mp4`](brag-output/brag.mp4) to watch the full 20-second TaskFlow launch showcase video.

---

## 📱 App Screens

| Screen | File | Description |
| :--- | :--- | :--- |
| **Animated Splash Screen** | `lib/Screens/splash_screen.dart` | Branded logo reveal with smooth fade, scale, glow pulse, and auto-auth routing |
| **Onboarding** | `lib/Screens/onboarding_screen.dart` | Clean introductory flow for first-time users |
| **Sign In & Sign Up** | `lib/Screens/login_screen.dart`, `signup_screen.dart` | Firebase Auth email/password login & registration with Welcome Back popup (5s auto-timer) |
| **Home Dashboard** | `lib/Screens/home_screen.dart` | Dynamic greeting, live Daily Progress Card, task summary counters, today's tasks, and first-time Empty State |
| **My Tasks & Search** | `lib/Screens/task_Screen.dart` | Real-time Firestore task list, instant search, quick category tabs, interactive checkboxes, and Lottie confetti celebration |
| **Filter Tasks** | `lib/Screens/filter_tasks_screen.dart` | Multi-filter screen by Status, Priority, Category, Due Date, and Sort Order with live matching count |
| **Add Task** | `lib/Screens/add_task_Screen.dart` | Create tasks with title, description, Due Date/Time pickers, Priority Level, Category, and *"Added to Your Flow 🚀"* confirmation dialog |
| **Task Details** | `lib/Screens/task_detail_screen.dart` | Full task overview, metadata grid, one-tap completion with celebration overlay, and inline delete confirmation |
| **Edit Task** | `lib/Screens/edit_task_screen.dart` | Update task title, notes, schedule, priority, and category in Firestore with *"Changes Saved!"* confirmation popup |
| **Calendar** | `lib/Screens/calender_Screen.dart` | Monthly `table_calendar` with purple dot indicators on scheduled task dates and daily task view |
| **Profile & Settings** | `lib/Screens/profile_screen.dart` | User profile header, productivity stats, preferences, and custom Cloud Active logout confirmation popup |

---

## ✨ Key Features

- **Firebase Authentication & Per-User Cloud Firestore:** Every user's profile (`users/{uid}`) and tasks (`users/{uid}/tasks/{taskId}`) sync in real time with per-user Firestore Security Rules.
- **Instant Completion Celebrations:** Checking off a task triggers a non-blocking Lottie confetti animation and a sliding **Task Completed! 🎉** card with instant **Undo**.
- **Smart Multi-Filter & Sorting:** Filter tasks by status, priority, category, or due date (`Today`, `Tomorrow`, `This Week`, `Overdue`) and sort by earliest due date, recent, or priority.
- **Custom Notched Bottom Navigation:** Center-docked Floating Action Button (`+`) with `CircularNotchedRectangle`, dynamic `CustomAppBar`, and back-button tab history (`PopScope`).

---

## 🛠️ Tech Stack & Packages

- **Framework:** [Flutter](https://flutter.dev/) (Dart `^3.12.2`)
- **Backend:** [`firebase_core`](https://pub.dev/packages/firebase_core), [`firebase_auth`](https://pub.dev/packages/firebase_auth), [`cloud_firestore`](https://pub.dev/packages/cloud_firestore)
- **UI & Animations:** [`google_fonts`](https://pub.dev/packages/google_fonts) (`Inter`), [`font_awesome_flutter`](https://pub.dev/packages/font_awesome_flutter), [`lottie`](https://pub.dev/packages/lottie)
- **Calendar & Formatting:** [`table_calendar`](https://pub.dev/packages/table_calendar), [`intl`](https://pub.dev/packages/intl)

---

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/CodeWith-Basit/taskflow-task-manager.git
   cd taskflow-task-manager
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

---

## 👨‍💻 Author

**Abdul Basit** ([@CodeWith-Basit](https://github.com/CodeWith-Basit))
