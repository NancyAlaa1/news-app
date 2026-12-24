# 📰 News App

A Flutter application that fetches articles from [NewsAPI](https://newsapi.org) and displays them in a clean, dark-themed feed. The project is built to practice **Clean Architecture** and state management with **Cubit**.

## 📱 Screenshots

| Home | Details |
|:---:|:---:|
| <img src="screenshots/home_screen.webp" alt="Home screen" width="280"> | <img src="screenshots/details_screen.webp" alt="Details screen" width="280"> |

## ✨ Features

- News feed fetched from a REST API (currently Bitcoin-related articles)
- Article cards with image, author, and title
- Fallbacks for missing images, authors, and titles
- Loading, success, and error states
- Custom app theme and named routes
- Tap an article to open its details screen
- Article description and content shown when available

## 🛠️ Tech Stack

| Area | Technology |
|---|---|
| Framework | Flutter (Dart 3.10+) |
| State management | `flutter_bloc` (Cubit) |
| Networking | `http` |
| Architecture | Clean Architecture, Repository pattern |
| Error handling | Sealed `ResultApi<T>` class |

## 🏗️ Architecture

```
UI → HomeCubit → Use Case → Repository → Data Source → API Service → NewsAPI
```

| Layer | Responsibility |
|---|---|
| **Presentation** | Screens, widgets, Cubit, and states |
| **Domain** | Entities, use cases, and contracts |
| **Data** | API calls, DTOs, and implementations |

API responses are parsed into **DTOs**, then mapped to **entities**, so the UI never deals with raw JSON.

## 📂 Project Structure

```
lib/
├── core/
│   ├── api/              # ResultApi
│   └── routes/           # AppRoutes
├── features/
│   ├── data/
│   │   ├── api/          # API interface and implementation
│   │   ├── model/        # DTOs
│   │   └── repo/         # Data source and repository implementations
│   ├── domain/
│   │   ├── entities/
│   │   ├── repo/         # Contracts
│   │   └── use_case/
│   └── presentation/
│       ├── view/         # Screens and widgets
│       └── view_model/   # Cubit and states
├── theme/
└── main.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK with Dart 3.10 or later
- Android Studio or Visual Studio Code
- A free API key from [NewsAPI](https://newsapi.org/register)

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/NancyAlaa1/news-app.git
   cd news-app
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Add your API key in `home_api_imp.dart` (inside `lib/features/data/api/`), replacing the existing `apiKey` value in both requests.

4. Run the app:

   ```bash
   flutter run
   ```

## 🗺️ Roadmap

- [ ] Filter articles by source
- [ ] Move the API key out of the source code
- [ ] Add unit and widget tests

## 👩‍💻 Developer

**Nancy Alaa** · [GitHub](https://github.com/NancyAlaa1)