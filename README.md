# 📝 Note Handler App

> A Flutter mobile application to create, read, update, and delete notes — powered by a REST API backend.

![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green)
![Language](https://img.shields.io/badge/Language-Dart-blue)
![Framework](https://img.shields.io/badge/Framework-Flutter-02569B)
![API](https://img.shields.io/badge/API-REST-orange)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

---

Here is the UI Design of tha App https://www.figma.com/design/tYmL3bPHhMjBvtk3xKVlWV/Untitled?node-id=0-1&t=sUcZdcgoTlGeLQ1e-1

## 📖 Overview

**Note Handler** is a Flutter mobile application that allows users to manage personal notes through a clean and simple interface. It performs full **CRUD (Create, Read, Update, Delete)** operations by communicating with a hosted REST API, making notes available across sessions without local storage.

---

## ✨ Features

| Feature | Description |
|---|---|
| ➕ **Add Note** | Create a new note with a title and content |
| 📋 **View Notes** | Display all saved notes in a scrollable list |
| ✏️ **Update Note** | Edit an existing note's title and content |
| 🗑️ **Delete Note** | Remove a note with a single tap on the delete icon |
| 🔄 **Live Sync** | All changes are synced instantly with the REST API |
| 🎨 **Custom UI** | Background images, Google Fonts, and a branded starter screen |

---

## 📱 Screens

### 1. Starter Screen (`Starterscreen.dart`)
The app's landing page with a branded background, app title, tagline, and a **Start Here** button that navigates to the Home Screen.

### 2. Home Screen (`Homescreen.dart`)
- Fetches and displays all notes from the API on load
- Each note shows its title and content in a card-style list tile
- Tap a note to open the Update screen
- Tap the delete icon to remove a note instantly
- Floating action button to navigate to the Add Note screen

### 3. Add Note Screen (`Addscreen.dart`)
- Two input fields for the note's title and content
- **Add** button sends a POST request to create the note and returns to the Home Screen

### 4. Update Note Screen (`Updatescreen.dart`)
- Pre-fills both fields with the selected note's existing data
- **Update** button sends a PUT request to save changes and returns to the Home Screen

---

## 🏗️ Project Structure

```
lib/
├── main.dart                        # App entry point
├── Note.dart                        # Note model (fromJson / toJson)
├── screen/
│   ├── Starterscreen.dart           # Landing / welcome screen
│   ├── Homescreen.dart              # Notes list screen
│   ├── Addscreen.dart               # Add new note screen
│   └── Updatescreen.dart            # Edit existing note screen
├── services/
│   └── ApiServices.dart             # All REST API calls (CRUD)
└── utils/
    └── style.dart                   # Shared text styles
```

---

## 🌐 API

This app connects to a hosted REST API:

**Base URL:**
```
https://mad-course-rest-note-api.vercel.app/api/notes
```

| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/api/notes` | Fetch all notes |
| `POST` | `/api/notes` | Create a new note |
| `PUT` | `/api/notes/:id` | Update a note by ID |
| `DELETE` | `/api/notes/:id` | Delete a note by ID |

### Note Model

```json
{
  "_id": "string",
  "title": "string",
  "content": "string"
}
```

---

## 🧩 Key Dependencies

| Package | Purpose |
|---|---|
| [`http`](https://pub.dev/packages/http) | HTTP requests to the REST API |
| [`google_fonts`](https://pub.dev/packages/google_fonts) | Custom fonts (Imprima, Roboto, Righteous, Rhodium Libre) |

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.0
  google_fonts: ^6.2.1
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK installed ([Install Flutter](https://docs.flutter.dev/get-started/install))
- Android Studio or VS Code with Flutter/Dart plugins
- A connected device or emulator

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/note-handler-app.git
   cd note-handler-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add assets** — place your background image in the `assets/` folder and declare it in `pubspec.yaml`:
   ```yaml
   flutter:
     assets:
       - assets/Background.jpeg
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

---

## 📦 Data Model

The `Note` model (`Note.dart`) maps the API response and supports JSON serialization.

```dart
// Parse API response
factory Note.fromJson(Map<String, dynamic> json) => Note(
  id: json['_id'],
  title: json['title'],
  content: json['content'],
);

// Serialize for API requests
Map<String, dynamic> toJson() => {
  'title': title,
  'content': content,
};
```

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
