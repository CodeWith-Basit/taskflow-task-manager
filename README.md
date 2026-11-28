<div align="center">

<img src="assets/images/taskflow_logo.jpg" alt="TaskFlow Logo" width="110" style="border-radius: 24px;" />

# ✨ TaskFlow — Modern Productivity & Task Manager

**Organize your day, effortlessly.**  
A sleek, lavender-clean Flutter productivity app engineered with **100% pure-Flutter custom animations**, fluid 3D onboarding, validated authentication flows, and a polished daily workflow experience.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.12+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![UI](https://img.shields.io/badge/Design-Lavender%20Clean-7C5CFC?style=for-the-badge)](lib/theme/app_colors.dart)
[![Animations](https://img.shields.io/badge/Animations-Pure%20Flutter-6244E8?style=for-the-badge)](lib/Screens/splash_screen.dart)

</div>

---

## 🚀 Why TaskFlow Stands Out

TaskFlow isn't just another to-do list—it's crafted end-to-end with attention to motion design, visual hierarchy, and frictionless UX:

| Experience | Highlights |
| :--- | :--- |
| 🎬 **Custom Animated Splash** | Zero external animation libraries. Built with a single `AnimationController`, staggered `Interval` curves, pulsing radial glow, `CustomPainter` checkmark stroke (`PathMetrics`), and a 400ms `FadeTransition` route. |
| 🧭 **3-Step 3D Onboarding** | Swipeable `PageView` featuring framed 3D illustrations (`onboard-1/2/3.png`), animated pill indicators, feature highlight chips, floating streak badge, and instant **Skip** navigation. |
| 🔐 **Login & Sign Up Flows** | Theme-matched authentication with required-field validation, email regex checks, password visibility toggles, **live 4-bar password strength meter**, Terms & Privacy agreement, Face ID quick-login button, and Google/Apple social actions. |
| 📊 **Home Dashboard** | Personalized greeting, daily streak counter, gradient **Daily Progress Card**, summary stat cards (*All*, *Pending*, *Completed*), and Today's Tasks overview. |
| ✅ **Smart Task Management** | Search bar with auto-dismiss keyboard, category filter chips (*All*, *Today*, *Upcoming*, *Complete*), priority badges, and an intuitive **Add Task** screen with date/time pickers and animated selectors. |
| 📅 **Interactive Calendar** | Monthly schedule powered by `table_calendar` with quick **Today** jump and daily agenda list. |
| 👤 **Pro Profile Hub** | Lavender-gradient profile header, verified **Pro Achiever** badge, completion/streak/on-time stats, grouped settings cards, and a styled **Log Out** action. |

---

## 🗺️ App Flow

```text
SplashScreen (2.15s staggered animation)
   └──► OnboardingScreen (3-step 3D walkthrough)
           └──► LoginScreen ◄──► SignupScreen (validated forms + live password meter)
                   └──► BottomNavigationBarWidget
                           ├── HomeScreen
                           ├── TaskScreen
                           ├── AddTaskScreen (Center Notched FAB)
                           ├── CalenderScreen
                           └── ProfileScreen
```

---

## 📁 Project Structure

```text
lib/
├── main.dart                         # App entrypoint (launches SplashScreen)
├── data/
│   └── dummy_task.dart               # Sample task list data
├── model/
│   └── task_model.dart               # Task data model
├── theme/
│   └── app_colors.dart               # Lavender Clean color system
├── Screens/
│   ├── splash_screen.dart            # Pure-Flutter staggered animated splash
│   ├── onboarding_screen.dart        # 3-step 3D onboarding walkthrough
│   ├── login_screen.dart             # Sign In screen with form validation
│   ├── signup_screen.dart            # Create Account with live password strength meter
│   ├── home_screen.dart              # Productivity dashboard
│   ├── task_Screen.dart              # Searchable & filterable task list
│   ├── add_task_Screen.dart          # Task creation with date/time & priority pickers
│   ├── calender_Screen.dart          # Interactive monthly calendar view
│   └── profile_screen.dart           # Profile stats, preferences & support hub
└── widgets/
    ├── bottom_navigation_bar.dart    # Notched BottomAppBar + center FAB + tab history
    ├── custom_app_bar.dart           # Branded app bar with subtitle, search & avatar
    ├── progress_card.dart
    ├── section_header.dart
    ├── task_card.dart
    └── task_summary_card.dart
```

---

## 🛠️ Tech Stack & Packages

- **Framework:** [Flutter](https://flutter.dev/) (Dart `^3.12.2`)
- **Typography:** [`google_fonts`](https://pub.dev/packages/google_fonts) (`Inter`)
- **Icons:** [`font_awesome_flutter`](https://pub.dev/packages/font_awesome_flutter) & Material Rounded Icons
- **Calendar & Formatting:** [`table_calendar`](https://pub.dev/packages/table_calendar), [`intl`](https://pub.dev/packages/intl)
- **Motion:** 100% Native Flutter (`AnimationController`, `Tween`, `CurvedAnimation`, `CustomPainter`, `PageRouteBuilder`)

---

## ⚡ Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/CodeWith-Basit/TaskFlow_App.git
   cd TaskFlow_App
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

<div align="center">
  <sub>Built with 💜 using Flutter</sub>
</div>
