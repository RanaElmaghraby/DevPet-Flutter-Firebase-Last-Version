# 🐠 DevPet

**Learn • Build • Solve • Grow**

DevPet is a gamified programming learning application built with Flutter and Firebase. It helps students develop programming skills through data structure quizzes, GitHub projects and Codeforces problem solving. An animated underwater environment reflects the user's progress.

## 1. Project idea and features

- **Learn:** Complete quizzes on Arrays, Linked Lists, Stacks, Queues, Trees and Graphs. Each topic contains two questions; answering both correctly earns 10 XP once.
- **Build:** Register a GitHub username and add eligible public, non-fork repositories belonging to that GitHub profile. Duplicate repositories are rejected. Projects contribute to level progression, not XP.
- **Solve:** Register a Codeforces handle and synchronize accepted problems. Each unique eligible problem earns 5 XP once, including existing accepted problems on the first synchronization.
- **Grow:** Track XP, completed topics, projects and solved problems through a live dashboard. Level-based backgrounds and animated fish and bubbles provide visual feedback.

| Level | Requirements |
| --- | --- |
| 1 | Starting level |
| 2 | At least 1 project and 3 completed topics |
| 3 | At least 2 projects and 6 completed topics |

## 2. Application screens

| Screen | Route | Responsibility |
| --- | --- | --- |
| Welcome | `/` | Introduces DevPet and provides entry to authentication. |
| Login | `/login` | Validates credentials, signs in and remembers the last successful email locally. |
| Register | `/register` | Creates a Firebase account and initial Firestore profile. |
| Dashboard | `/dashboard` | Displays live progress, XP, level, statistics and navigation. |
| Learning | `/learn` | Lists six topics and their completion status. |
| Quiz | `/quiz` | Receives the selected topic, checks answers and awards eligible XP. |
| Projects | `/build` | Connects a GitHub profile, checks repositories and displays saved projects. |
| Problems | `/problems` | Connects a Codeforces handle and synchronizes solved problems. |

The router protects authenticated screens and redirects signed-in users away from authentication screens. Logout is available in the dashboard sidebar.

## 3. Project folders and file structure

The following tree focuses on application source files and important project configuration. Generated platform internals are intentionally omitted.

```text
DevPet/
├── android/                     # Android platform project
├── ios/                         # iOS platform project
├── web/                         # Web platform project
├── linux/                       # Linux platform project
├── macos/                       # macOS platform project
├── windows/                     # Windows platform project
├── assets/
│   └── images/                  # Underwater backgrounds and visual assets
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── app.dart
│   │   ├── router.dart
│   │   └── theme/
│   │       ├── app_colors.dart
│   │       └── app_theme.dart
│   ├── models/
│   │   ├── github_user_model.dart
│   │   ├── github_repo_model.dart
│   │   ├── problem_model.dart
│   │   └── question_model.dart
│   ├── screens/
│   │   ├── onboarding/
│   │   │   └── welcome_screen.dart
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   └── register_screen.dart
│   │   ├── dashboard/
│   │   │   ├── dashboard_screen.dart
│   │   │   ├── dashboard_data.dart
│   │   │   ├── dashboard_card.dart
│   │   │   ├── dashboard_sidebar.dart
│   │   │   └── sidebar_item.dart
│   │   ├── learning/
│   │   │   ├── learning_screen.dart
│   │   │   ├── quiz_screen.dart
│   │   │   └── quiz_data.dart
│   │   ├── build/
│   │   │   └── build_screen.dart
│   │   └── problems/
│   │       └── problems_screen.dart
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── database_service.dart
│   │   ├── github_service.dart
│   │   ├── codeforces_service.dart
│   │   └── preferences_service.dart
│   ├── utils/
│   │   ├── validators.dart
│   │   └── level_helper.dart
│   └── widgets/
│       ├── background_widget.dart
│       ├── user_background.dart
│       ├── fish_animation.dart
│       └── bubble_animation.dart
├── test/
├── .gitignore
├── .metadata
├── analysis_options.yaml
├── firebase.json
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 4. File responsibilities

### Application core

| File | Responsibility |
| --- | --- |
| `lib/main.dart` | Application entry point; initializes Flutter and Firebase before starting the app. |
| `core/app.dart` | Root application widget; connects the theme and router through `MaterialApp.router`. |
| `core/router.dart` | Defines routes, authentication redirects, quiz argument passing and the dashboard data stream. |
| `core/theme/app_colors.dart` | Centralizes reusable application colors. |
| `core/theme/app_theme.dart` | Defines shared application styling using `ThemeData`. |

### Models

| File | Responsibility |
| --- | --- |
| `models/github_user_model.dart` | Represents a GitHub user, including stable ID, username and profile information; parses API JSON. |
| `models/github_repo_model.dart` | Represents repository metadata, owner ID, visibility and fork status; parses API JSON. |
| `models/problem_model.dart` | Represents a Codeforces problem and its unique contest/index identifier; parses API JSON. |
| `models/question_model.dart` | Defines the data structure used by quiz questions. |
| `screens/dashboard/dashboard_data.dart` | Converts Firestore profile data into typed dashboard statistics. |

### Screens and screen-specific widgets

| File (relative to `lib/screens/`) | Responsibility |
| --- | --- |
| `onboarding/welcome_screen.dart` | Welcome UI and navigation to authentication. |
| `auth/login_screen.dart` | Login form, validation, loading/error states, saved email and navigation after login. |
| `auth/register_screen.dart` | Registration form, validation and account creation flow. |
| `dashboard/dashboard_screen.dart` | Main progress dashboard and composition of visual components. |
| `dashboard/dashboard_card.dart` | Reusable dashboard statistics card. |
| `dashboard/dashboard_sidebar.dart` | Sidebar navigation and logout action. |
| `dashboard/sidebar_item.dart` | Reusable navigation item with selected styling and tap handling. |
| `learning/learning_screen.dart` | Topic list, completion indicators and navigation to quizzes. |
| `learning/quiz_data.dart` | Local question bank organized by topic. |
| `learning/quiz_screen.dart` | Question interaction, answer checking, score, retry and completion reward. |
| `build/build_screen.dart` | GitHub account form, repository verification workflow and saved project list. |
| `problems/problems_screen.dart` | Codeforces account form, synchronization action, progress and feedback. |

### Services

| File | Responsibility |
| --- | --- |
| `services/auth_service.dart` | Firebase email/password authentication and initial user profile creation. |
| `services/database_service.dart` | Firestore streams and transactions; saves accounts, topics, projects and solved problems; updates XP and levels and prevents duplicate rewards. |
| `services/github_service.dart` | Uses Dio to retrieve GitHub users and repositories and check repository eligibility. |
| `services/codeforces_service.dart` | Uses Dio to validate handles, retrieve submissions and collect unique accepted problems. |
| `services/preferences_service.dart` | Saves and retrieves the last successful login email with SharedPreferences; does not store passwords. |

### Utilities and reusable widgets

| File | Responsibility |
| --- | --- |
| `utils/validators.dart` | Reusable form input validation. |
| `utils/level_helper.dart` | Calculates the level from completed topics and projects. |
| `widgets/background_widget.dart` | Selects and displays level-based underwater visuals. |
| `widgets/user_background.dart` | Listens to the current user's level and supplies the appropriate background to authenticated screens. |
| `widgets/fish_animation.dart` | Implements animated fish visuals. |
| `widgets/bubble_animation.dart` | Implements animated bubble visuals. |

### Project configuration

| File or folder | Responsibility |
| --- | --- |
| `pubspec.yaml` | Declares packages, assets and project metadata. |
| `pubspec.lock` | Records resolved dependency versions for reproducible installs. |
| `analysis_options.yaml` | Configures Dart analyzer and lint rules. |
| `firebase.json` | Firebase tooling configuration. |
| `.gitignore` | Excludes unwanted local, generated or sensitive files from version control. |
| `.metadata` | Flutter project metadata used by tooling. |
| `assets/images/` | Image resources used by the underwater UI. |
| `test/` | Location for automated Flutter tests. |
| Platform folders | Native and web build configuration and generated plugin integration. |
| `README.md` | Project documentation and study guide. |

## 5. How the project works

```mermaid
flowchart TD
    A[main.dart] --> B[app.dart]
    B --> C[router.dart]
    C --> D[Welcome / Authentication]
    C --> E[Authenticated screens]
    D --> F[AuthService]
    F --> G[Firebase Authentication]
    F --> H[Cloud Firestore]
    E --> I[DatabaseService]
    E --> J[GitHubService]
    E --> K[CodeforcesService]
    J --> L[GitHub REST API]
    K --> M[Codeforces API]
    I --> H
    H --> N[Live dashboard and backgrounds]
```

The architecture separates UI, models, services and utilities. Screens handle user interaction; services handle external systems; models represent data; utilities contain reusable rules. Built-in Flutter state management is used instead of an external state management package.

### Firestore data and rewards

User documents are stored under `users/{uid}`. Important fields include `username`, `email`, `xp`, `level`, `topicsLearned`, `projects`, `solvedProblems`, `completedTopics`, `completedProjects`, `completedProblems`, GitHub profile fields and `codeforcesHandle`.

Firestore transactions check existing records before applying rewards or updating counters. Streams deliver updated statistics to the UI. The initial profile also includes fields such as `createdAt` and `streak`; this does not imply that a complete streak feature is implemented.

## 6. Recommended study order

Study by dependency and feature rather than alphabetical file order.

| Step | Files to study in order | What to understand |
| --- | --- | --- |
| 1 | `pubspec.yaml` → `main.dart` → `core/app.dart` | Dependencies, assets, Firebase initialization and application startup. |
| 2 | `app_colors.dart` → `app_theme.dart` | Colors and centralized themes. |
| 3 | `background_widget.dart` → `fish_animation.dart` → `bubble_animation.dart` → `welcome_screen.dart` | Widget composition, Stack, assets, responsive layouts and animation. |
| 4 | `validators.dart` → `auth_service.dart` → `register_screen.dart` → `preferences_service.dart` → `login_screen.dart` | Forms, controllers, validation, asynchronous authentication and local storage. |
| 5 | `router.dart` | Routes, redirect, push, go and extra arguments. Revisit this file after studying each feature. |
| 6 | `dashboard_data.dart` → `level_helper.dart` → `database_service.dart` (userRef and getUserData) | Models, Firestore documents, streams and business rules. |
| 7 | `dashboard_card.dart` → `sidebar_item.dart` → `dashboard_sidebar.dart` → `dashboard_screen.dart` → `user_background.dart` | Reusable widgets, live progress, navigation and shared backgrounds. |
| 8 | `question_model.dart` → `quiz_data.dart` → `learning_screen.dart` → `quiz_screen.dart` → `database_service.dart` (completeTopic) | Lists, quiz state, passing data, transactions and XP. |
| 9 | `github_user_model.dart` → `github_repo_model.dart` → `github_service.dart` → `build_screen.dart` → `database_service.dart` (GitHub methods) | REST APIs, JSON parsing, repository validation and project persistence. |
| 10 | `problem_model.dart` → `codeforces_service.dart` → `problems_screen.dart` → `database_service.dart` (Codeforces methods) | API requests, filtering, sets, deduplication and incremental XP. |
| 11 | `analysis_options.yaml` → `test/` → review all features | Static analysis, testing, refactoring and end-to-end verification. |

For each feature, trace one user action from the screen to the service, then to the model or database, and finally back to the UI.

## 7. Tools and technologies

| Tool / technology | Purpose |
| --- | --- |
| Flutter | Cross-platform application framework. |
| Dart | Programming language. |
| `material_ui` | Material-style UI widgets used by the application. |
| Firebase Core | Initializes Firebase. |
| Firebase Authentication | Email/password registration, login and logout. |
| Cloud Firestore | Persistent user profiles and progress, real-time streams and transactions. |
| `go_router` | Declarative navigation and route guards. |
| `dio` | HTTP requests and API error handling. |
| `shared_preferences` | Local email preference persistence. |
| GitHub REST API | Public user and repository information. |
| Codeforces API | User information and accepted submission history. |
| FlutterFire CLI / Firebase CLI | Firebase configuration tooling. |
| VS Code | Development environment. |
| Chrome | Web development and manual testing. |
| Git / GitHub | Version control and repository hosting. |
| Flutter analyzer | Static code and lint checks. |

## 8. Concepts covered

| Category | Concept | Example in DevPet |
| --- | --- | --- |
| Dart | Classes, constructors, named parameters | Models, services and widgets |
| Dart | Encapsulation and private members | Controllers, private methods and service fields |
| Dart | Null safety and type checking | Router arguments and Firestore data checks |
| Dart | Lists, maps and sets | Quiz bank, profile data and unique solved problems |
| Dart | Collection methods | `map`, `any`, `contains`, `addAll` |
| Dart | JSON deserialization | Model `fromJson` factories |
| Dart | Generics | `List<String>`, `Stream<DashboardData>`, typed transactions |
| Dart | Futures, async/await | Login, API requests and database writes |
| Dart | Streams | Live user progress and background updates |
| Dart | Exceptions and error handling | API, authentication and database failures |
| Flutter | StatelessWidget and StatefulWidget | Reusable cards and interactive forms/quizzes |
| Flutter | State and setState | Loading flags, selected answers and feedback |
| Flutter | Widget lifecycle | `initState`, `dispose` and mounted checks |
| Flutter | Widget composition | Dashboard cards, sidebar and shared backgrounds |
| Flutter | Row, Column, Stack | Dashboard layout and underwater UI |
| Flutter | ListView.builder | Learning topics and saved projects |
| Flutter | Responsive layouts | Authentication layouts and visual sizing |
| Flutter | Form, GlobalKey, TextEditingController | Authentication and account input forms |
| Flutter | Input validation | Reusable validators and form validation |
| Flutter | ThemeData and colors | Centralized theme configuration |
| Flutter | Assets and images | Underwater backgrounds and fish visuals |
| Flutter | Animation | Fish and bubble movement |
| Flutter | StreamBuilder | Real-time dashboard and user background |
| Flutter | Loading, error and empty states | API screens and dashboard feedback |
| Navigation | Declarative routes | `GoRouter` and `GoRoute` |
| Navigation | Route guards | Authentication redirect |
| Navigation | Data passing | Quiz topic passed through `state.extra` |
| Navigation | push and go | Feature navigation and authentication flow |
| Networking | REST APIs and HTTP GET | GitHub and Codeforces services |
| Networking | Query parameters and JSON | Codeforces handle requests and response parsing |
| Firebase | Authentication and user UID | User identity and profile lookup |
| Firebase | Collections and documents | `users/{uid}` |
| Firebase | Real-time snapshots | Progress synchronization |
| Firebase | Transactions and atomic increments | Duplicate prevention and XP updates |
| Storage | Key-value persistence | Last login email in SharedPreferences |
| Architecture | Separation of concerns | Screens, models, services, utilities and widgets |
| Clean code | DRY and reusable methods | Shared Firestore data checks and validators |
| Business logic | Gamification and deduplication | LevelHelper, unique topics, repositories and problems |
| Development | Static analysis and version control | `flutter analyze`, Git commits and GitHub |

## 9. Getting started

Prerequisites: Flutter SDK, Dart, Git, Chrome (for web development), and an appropriately configured Firebase project.

```bash
git clone https://github.com/RanaElmaghraby/DevPet-Flutter-Firebase-Last-Version.git
cd DevPet-Flutter-Firebase-Last-Version
flutter pub get
flutter run -d chrome
```

Firebase configuration must be available for the selected platform. If configuration is missing, an authorized developer can configure it with FlutterFire CLI. Enable email/password authentication and configure Firestore security rules for the intended environment. Do not commit private service account keys or other secrets. Do not overwrite the existing Firebase project or delete user data.

## 10. Verification and limitations

```bash
flutter analyze
flutter test
```

Static analysis reported no issues during the latest reported development check. A complete automated test run and release build have not been confirmed here.

- GitHub and Codeforces usernames are linked using public API data, not OAuth or proof of account ownership.
- Codeforces submissions are made on Codeforces itself; DevPet synchronizes accepted results.
- Client-side validation and route guards do not replace Firestore security rules or trusted server-side reward verification.
- API availability and rate limits can affect synchronization.
- Core features are implemented; further clean-code review, testing and release preparation may continue.

## Developer

**Rana Elmaghraby** — DevPet Flutter & Firebase project.
