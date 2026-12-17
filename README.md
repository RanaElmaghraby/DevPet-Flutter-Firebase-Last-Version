# 🐠 DevPet
### Learn • Build • Solve • Grow

DevPet is a gamified programming education application built with Flutter and Firebase. It encourages developers to improve their programming skills through learning Data Structures, solving coding problems, and building real-world projects.

Users earn XP points, complete learning topics, solve programming challenges, and watch their underwater fish character evolve as they progress.

---

## 📌 Project Overview

DevPet combines three main learning activities:

### 1. 📚 Learn
- Learn Data Structures and programming concepts.
- Complete interactive quizzes.
- Track completed learning topics.
- Earn XP through learning achievements.

### 2. 💻 Projects
- Add public GitHub repositories.
- Verify repositories using the GitHub API.
- Display repository information.
- Track personal development projects.

### 3. 🧩 Problems
- Connect a Codeforces account.
- Submit Codeforces problem submissions.
- Verify accepted solutions.
- Track solved problems and progress.

### 🎮 Gamification
- Earn XP through activities.
- Progress through different levels.
- Unlock new fish characters.
- Change underwater backgrounds based on the user's level.
- Track learning and coding achievements.

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform UI framework |
| Dart | Main programming language |
| Firebase Authentication | User registration and login |
| Cloud Firestore | Cloud database |
| go_router | Application navigation |
| Dio | HTTP networking |
| shared_preferences | Local data persistence |
| ThemeData | Centralized application styling |

**Architecture approach:** Organized folders, reusable widgets, and separated services.

**State Management:** No external State Management package is used. The application relies on Flutter's built-in StatefulWidget, setState, FutureBuilder, and StreamBuilder where appropriate.

---

## 🎨 Design & User Interface

DevPet uses an underwater visual identity with animated fish, floating bubbles, and dynamic ocean backgrounds.

The visual experience includes:
- Responsive Welcome Screen.
- Login and Registration screens.
- Animated fish characters.
- Animated bubbles.
- Level-based underwater backgrounds.
- Gamified Dashboard.
- User statistics and progress indicators.
- Reusable UI components.

---

## 📂 Project Structure

```text
lib/
│
├── main.dart
│
├── core/
│   ├── app.dart
│   ├── router.dart
│   └── theme/
│       ├── app_colors.dart
│       └── app_theme.dart
│
├── models/
│
├── screens/
│   ├── onboarding/
│   │   └── welcome_screen.dart
│   │
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   │
│   └── dashboard/
│       ├── dashboard_screen.dart
│       ├── dashboard_data.dart
│       ├── dashboard_sidebar.dart
│       ├── sidebar_item.dart
│       └── dashboard_card.dart
│
├── services/
│   └── auth_service.dart
│
├── utils/
│   └── validators.dart
│
└── widgets/
    ├── fish_animation.dart
    ├── bubble_animation.dart
    └── background_widget.dart
```

The structure will expand as additional features and services are implemented.

---

## ✅ Development Progress

### Completed

- [x] Created a clean Flutter project.
- [x] Established the initial folder structure.
- [x] Implemented the Welcome Screen.
- [x] Integrated existing fish and bubble animations.
- [x] Added responsive sizing for animation elements.
- [x] Created centralized AppColors.
- [x] Configured ThemeData.
- [x] Implemented Login UI.
- [x] Implemented Registration UI.
- [x] Added Form and GlobalKey<FormState>.
- [x] Added email and password validation.
- [x] Added password visibility controls.
- [x] Created reusable validation methods.
- [x] Implemented responsive authentication layouts.
- [x] Installed and configured go_router.
- [x] Created routes for Welcome, Login, Register, and Dashboard.
- [x] Implemented basic navigation between authentication screens.
- [x] Implemented Dashboard UI based on the original DevPet design.
- [x] Created DashboardData.
- [x] Added reusable Dashboard statistics cards.
- [x] Added level-based background selection.
- [x] Added XP and Codeforces progress indicators.
- [x] Connected the new application to the existing Firebase project.
- [x] Configured Firebase for Android and Web.
- [x] Initialized Firebase in main.dart.
- [x] Installed Firebase Core, Authentication, and Cloud Firestore packages.
- [x] Created AuthService.
- [x] Implemented Firebase email/password registration logic.
- [x] Added username display name updates.
- [x] Added Firestore user profile creation logic.
- [x] Implemented Firebase login logic.
- [x] Added loading indicators and Firebase authentication error handling.
- [x] Successfully tested user registration with Firebase.
- [x] Verified the initial Flutter widget test.

### Current Development Stage

Firebase Authentication and Firestore integration have been started. User registration has been tested successfully.

The login screen has been prepared for Firebase integration. The authentication flow, protected routes, and live Dashboard data integration still require final implementation and testing.

---

## 🚀 Upcoming Development Roadmap

### Phase 1 — Complete Authentication
- [ ] Finalize Firebase login testing.
- [ ] Implement logout.
- [ ] Handle authentication state changes.
- [ ] Improve authentication error handling.
- [ ] Handle partial registration failures safely.

### Phase 2 — Navigation & Route Protection
- [ ] Implement go_router redirect.
- [ ] Protect Dashboard from unauthenticated access.
- [ ] Redirect authenticated users appropriately.
- [ ] Implement proper logout navigation.
- [ ] Complete data passing between screens.

### Phase 3 — Firestore Integration
- [ ] Finalize the user profile data model.
- [ ] Retrieve user information from Firestore.
- [ ] Connect Dashboard to real user data.
- [ ] Synchronize XP and level progression.
- [ ] Preserve existing user data and collection structures.

### Phase 4 — Learning Module
- [ ] Implement learning topics.
- [ ] Build quiz screens.
- [ ] Add quiz validation.
- [ ] Save completed topics.
- [ ] Implement XP rewards.

### Phase 5 — Projects Module
- [ ] Integrate Dio.
- [ ] Create GitHub project models with fromJson.
- [ ] Implement a separate GitHub API service.
- [ ] Verify public repositories.
- [ ] Save projects in Firestore.
- [ ] Handle loading, error, empty, and retry states.

### Phase 6 — Problems Module
- [ ] Create Codeforces models with fromJson.
- [ ] Implement a separate Codeforces API service.
- [ ] Verify accepted submissions.
- [ ] Prevent duplicate submissions.
- [ ] Update solved-problem statistics.
- [ ] Award XP for eligible achievements.

### Phase 7 — Local Storage
- [ ] Integrate shared_preferences.
- [ ] Save meaningful local preferences.
- [ ] Verify persistence after application restart.

### Phase 8 — Final Quality & Submission
- [ ] Complete responsive UI testing.
- [ ] Review widget and service organization.
- [ ] Fix analyzer warnings.
- [ ] Complete unit and widget tests.
- [ ] Prepare project documentation.
- [ ] Publish the final public GitHub repository.
- [ ] Build and publish the release APK.

---

## 🔥 Firebase Configuration

The project reuses an existing Firebase project.

**Firebase Project ID:**
`petdev-rana-2006`

**Configured platforms:**
- Web
- Android (registered, although Chrome is the primary development target)

Firebase services:
- Firebase Authentication
- Cloud Firestore

Firebase configuration files are generated using FlutterFire CLI.

Do not replace the existing Firebase project or delete its existing user data.

---

## ⚙️ Getting Started

### Prerequisites
- Flutter SDK
- Dart SDK
- Visual Studio Code
- Google Chrome
- Firebase CLI
- FlutterFire CLI

### Installation

Clone the repository:

```bash
git clone https://github.com/RanaElmaghraby/DevPet-Flutter-Firebase-Last-Version.git
```

Navigate to the project:

```bash
cd DevPet-Flutter-Firebase-Last-Version
```

Install dependencies:

```bash
flutter pub get
```

Run the application on Chrome:

```bash
flutter run -d chrome
```

### Firebase Setup

The application requires Firebase configuration for Web.

Use the Firebase project configuration and FlutterFire CLI to configure the Web application. Do not commit private service account credentials or other server-side secrets.

---

## 🧪 Testing

Run static analysis:

```bash
flutter analyze
```

Run tests:

```bash
flutter test
```

---

## 📌 Project Status

**Status:** In Development

DevPet is being rebuilt using a clean and organized Flutter structure while preserving the original application's design, animations, and core functionality.

The current focus is completing Firebase Authentication, protected navigation, and real user data integration before implementing the remaining learning and coding modules.

---

## 👩‍💻 Development

**Developer:** Rana Elmaghraby

**Repository:** [DevPet-Flutter-Firebase-Last-Version](https://github.com/RanaElmaghraby/DevPet-Flutter-Firebase-Last-Version)

**Main Goal:** Build a complete, responsive, gamified programming learning application while maintaining clean, understandable, and maintainable code.
