
# DailyDoo – Flutter To-Do List Android App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.50.2-blue?logo=flutter" />
  <img src="https://img.shields.io/badge/Language-Dart-blue?logo=dart" />
  <img src="https://img.shields.io/badge/Platform-Android-green?logo=android" />
  <img src="https://img.shields.io/badge/Status-Development-orange" />
</p>

## 📌 Project Overview

DailyDoo is a Flutter-based Android To-Do List application designed to help users organize their daily activities, manage tasks, and track their productivity.

The application allows users to create, update, delete, and complete tasks. It also supports task categories, priority management, date and time scheduling, and local notifications for reminders.

DailyDoo features a cute 3D clay-style character interface with a soft pastel colour theme. Its design combines peach, lime green, cream, and purple accents to provide a friendly and visually engaging user experience.

The application uses local storage to retain task information on the device.

This project was developed to gain practical experience in Flutter application development, Dart programming, local data storage, notification integration, and Android app development.

## ✨ Key Features

- **Task Management:** Create, edit, and delete daily tasks.
- **Task Details:** Add descriptions and other relevant task information.
- **Task Categories:** Organize tasks using categories.
- **Priority Management:** Assign priority levels to tasks.
- **Task Completion:** Mark tasks as completed or pending.
- **Date and Time Scheduling:** Set dates and times for tasks.
- **Task Reminders:** Schedule local notifications for task reminders.
- **Task Filtering:** View tasks based on their status or category.
- **Progress Tracking:** Monitor task completion and daily productivity.
- **Local Data Storage:** Store task information using SharedPreferences.
- **Light and Dark Themes:** Support light and dark appearance modes.
- **Cute 3D Interface:** Character-based clay-style UI with pastel colours.
- **Custom App Icon:** DailyDoo-themed application launcher icon.

## 🛠️ Technologies Used

| Technology / Package | Purpose |
|---|---|
| Flutter | Android application development |
| Dart | Programming language |
| Android Studio | Development environment |
| shared_preferences | Local task data storage |
| flutter_local_notifications | Local task reminder notifications |
| timezone | Timezone-aware notification scheduling |
| flutter_launcher_icons | Application launcher icon generation |

## 🎨 UI Theme – Cute 3D Clay + Pastel Character Theme

DailyDoo follows a cute, modern, and colourful 3D clay-style design.

The interface uses a cute girl character illustration and 3D-style UI elements to create a friendly task management experience.

**Colour Palette**

| Colour | Hex Code |
|---|---|
| Peach | `#F6D8C8` |
| Lime Green | `#D7EF9A` |
| Cream | `#FFF5E9` |
| Purple Accent | Used for dark mode |
| Soft Pastel Shades | Used across cards and UI elements |

**Design Elements**

- Cute 3D clay-style girl character.
- Rounded task cards and buttons.
- Pastel colour combinations.
- Colourful category cards.
- Circular progress indicator.
- 3D-style achievement and trophy elements.
- Dark mode with purple accents.
- Consistent character-based visual design.

## ⚙️ Working Approach

### 1. Task Creation
- Users enter a task title.
- Additional task details can be provided.
- Users select the task date and time.
- Users assign a category and priority.
- The task is stored locally.

### 2. Task Management
- Users can view their saved tasks.
- Existing tasks can be edited.
- Unwanted tasks can be deleted.
- Tasks can be marked as completed.

### 3. Task Reminders
- Users can schedule reminders for tasks.
- The notification service handles scheduled notifications.
- Timezone support is used for scheduling.
- Notifications can be cancelled when required.

### 4. Task Storage
- Task information is converted into JSON.
- SharedPreferences stores the task data locally.
- Saved data can be loaded when the application is opened again.

## 🔄 Application Workflow

```text
                  Start
                    |
                    v
               Splash Screen
                    |
                    v
                Home Screen
                    |
          +---------+----------+
          |         |          |
          v         v          v
       Add Task  View Tasks  Progress
          |         |
          v         v
     Enter Details  Select Task
          |         |
          v         v
     Set Date &    Edit / Delete /
        Time       Complete Task
          |
          v
     Select Category
          |
          v
     Set Priority
          |
          v
       Save Task
          |
          v
    Local Storage
          |
          v
    Schedule Reminder
          |
          v
     Task Management
```

## 📱 Application Screens

DailyDoo is planned around eight main screens with a consistent cute 3D clay-style design.

| Screen | Description |
|---|---|
| Splash Screen | Displays the DailyDoo app introduction. |
| Onboarding Screen | Introduces the application and its purpose. |
| Home Dashboard | Displays tasks, categories, and progress information. |
| Add Task Screen | Allows users to create new tasks. |
| Task Details Screen | Displays task information and available task actions. |
| Calendar Screen | Helps users view and organize scheduled tasks. |
| Achievements Screen | Displays productivity progress and achievement elements. |
| Settings Screen | Provides application preferences, including theme settings. |

## 📸 Application Screenshots

Add actual application screenshots to the `screenshots/` folder and update the image paths below.

### 1. Splash Screen
![Splash Screen](screenshots/splash.png)

### 2. Onboarding Screen
![Onboarding Screen](screenshots/onboarding.png)

### 3. Home Dashboard
![Home Dashboard](screenshots/home.png)

### 4. Add Task Screen
![Add Task Screen](screenshots/add_task.png)

### 5. Task Details Screen
![Task Details Screen](screenshots/task_details.png)

### 6. Calendar Screen
![Calendar Screen](screenshots/calendar.png)

### 7. Achievements Screen
![Achievements Screen](screenshots/achievements.png)

### 8. Settings Screen
![Settings Screen](screenshots/settings.png)

## 📂 Project Structure

```text
to_do_list_new/
│
├── android/
│
├── assets/
│   └── icons/
│       └── dailydoo_icon.png
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   └── task_model.dart
│   │
│   ├── services/
│   │   └── notification_service.dart
│   │
│   ├── screens/
│   │
│   ├── storage/
│   │
│   └── theme/
│       └── app_theme.dart
│
├── test/
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

*Note: Update the folder and file names above if your final project structure differs.*

## 🚀 Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio
- Android Emulator or Android Device

### Step 1: Clone the Repository

```bash
git clone https://github.com/rojasri02/to_do_list_new.git
```

### Step 2: Navigate to the Project Directory

```bash
cd to_do_list_new
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Run the Application

```bash
flutter run
```

## 📖 How to Use

1. Launch the DailyDoo application.
2. Open the home dashboard.
3. Add a new task.
4. Enter the task title and description.
5. Select the date and time.
6. Choose a category and priority.
7. Save the task.
8. Set a reminder when required.
9. View, edit, or delete tasks.
10. Mark tasks as completed to track progress.

## 💾 Data Storage

DailyDoo uses SharedPreferences for local data storage.

Task information is converted into JSON format before being saved.

The application uses a local storage key to retain task information between application sessions.

## 🔔 Notification System

The application integrates `flutter_local_notifications` for local task reminders.

The `timezone` package supports timezone-aware scheduling.

The notification service handles:

- Notification permission requests.
- Task reminder scheduling.
- Cancellation of task notifications.
- Cancellation of completed or past task reminders.
- Scheduling reminders for saved tasks.

## 🧪 Testing

The project was checked using Flutter development tools.

- Flutter application execution.
- Task model and data handling.
- Local storage integration.
- Notification service integration.
- Application build verification.

## 📦 Build APK

To generate a release APK, execute:

```bash
flutter build apk --release
```

**APK Output Location**

```text
build/app/outputs/flutter-apk/app-release.apk
```

The generated APK can be transferred to a compatible Android device for installation.

## 🎯 Project Objectives

- To develop an Android application using Flutter and Dart.
- To understand mobile application development.
- To implement task creation and management.
- To integrate local data storage.
- To implement local task reminder notifications.
- To understand timezone-aware notification scheduling.
- To design a consistent and user-friendly mobile interface.
- To improve practical programming and application development skills.

## 🔮 Future Enhancements

The following features can be considered for future versions:

- Cloud backup and synchronization.
- User authentication.
- Cross-device task synchronization.
- Advanced productivity analytics.
- Recurring task management.
- Additional customization options.
- More achievement levels and productivity insights.

## 👩‍💻 Developed By

**Rojasri K**

B.Tech – Information Technology

GitHub: [rojasri02](https://github.com/rojasri02)

Project Repository: [DailyDoo – To-Do List](https://github.com/rojasri02/to_do_list_new)

## ⭐ Support

If you find this project useful, consider giving the repository a star on GitHub!
