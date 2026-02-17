# 🚗 CarMarket Pro — Flutter Mobile App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/State_Management-Provider-FF6F00?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green?style=for-the-badge)

**A cross-platform mobile application for buying and renting cars, with intelligent price prediction powered by Machine Learning.**

*Part of the CarMarket Pro full-stack project — ENSI 2025*

</div>

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [Environment Setup](#-environment-setup)
- [Running the App](#-running-the-app)
- [API Integration](#-api-integration)
- [Screenshots](#-screenshots)
- [Team](#-team)

---

## 🌟 Overview

CarMarket Pro is a hybrid mobile application built with Flutter, designed to simplify the car buying and rental experience. Users can browse a catalog of vehicles, filter by preferences, make reservations or purchases, get AI-powered price predictions, and manage all their transactions in one place.

This repository covers the **Flutter mobile frontend** only. The full project also includes:
- **React Web Dashboard** (Admin interface)
- **Backend API** (Express.js / Spring Boot / FastAPI)
- **ML Microservice** (FastAPI + scikit-learn/XGBoost)

---

## ✨ Features

### 🔐 Authentication
- User registration with full name, email, and password
- Secure login with JWT token management
- Auto-login on app launch (token persistence)
- HTTP interceptor for automatic token injection
- Logout with local storage cleanup

### 🚘 Car Catalog
- Browse all available cars with rich card UI
- **Advanced Filters:**
  - Brand
  - Fuel type (Gasoline, Hybrid, Electric)
  - Transmission (Automatic, Manual)
  - Price range slider
  - Year range slider
- **Sorting:** Price, Year, Mileage (ascending/descending)
- Real-time search by brand or model
- Active filter chips with individual removal
- Results count display
- Availability status badges (Available / Rented / Sold)

### 🔍 Car Details
- Full car specifications
- Image gallery with swipe and page indicators
- Availability status
- Purchase price + daily rental rate
- Quick stats (Year, Mileage, Fuel, Transmission)
- Feature chips
- Favorite toggle
- Price prediction modal
- Rent / Buy action buttons

### 📅 Reservation System
- Date picker (start and end date)
- Automatic duration and price calculation
- Date validation (no past dates, end > start)
- Optional notes field
- Reservation confirmation dialog
- My Reservations page:
  - Filter by status (Pending / Confirmed / Completed / Cancelled)
  - Cancel reservation with confirmation
  - Pull to refresh
  - Detailed reservation view
  - Gradient status header
  - Navigate to car details from reservation

### 💳 Purchase & Payment
- Credit/Debit Card payment form:
  - Auto-formatted card number (XXXX XXXX XXXX XXXX)
  - MM/YY expiry auto-formatting
  - CVV field (hidden)
  - Save card option
- PayPal payment option
- Shipping address collection
- Real-time form validation
- Payment processing simulation
- Purchase success screen with transaction details
- Purchase History:
  - Filter by payment status
  - Full purchase details view
  - Transaction ID tracking

### 🤖 Price Prediction
- Input form: Brand, Model, Year, Mileage
- Estimated market value display
- Simulated ML prediction (ready for real API)
- Prediction from car detail screen

### 🔔 Notifications
- **In-app notification center:**
  - Reservation confirmed / cancelled
  - Purchase successful
  - Pick-up reminders
  - Return reminders
  - General announcements
- Unread badge counter on notification bell
- Mark as read / mark all as read
- Swipe to delete
- Clear all with confirmation
- Time-relative display ("Just now", "2h ago", etc.)
- Color-coded icons by notification type
- **System push notifications** (via `flutter_local_notifications`)

### 👤 User Profile
- Profile overview (name, email, avatar initials)
- My Reservations shortcut
- Purchase History shortcut
- Favorites shortcut
- Settings shortcut
- Logout

### 🏠 Home Dashboard
- Personalized welcome message
- Search bar (redirects to catalog)
- Quick action cards:
  - Browse Cars → Cars tab
  - Price Prediction → Prediction tab
  - My Reservations → Reservations page
  - My Purchases → Purchases page

---

## 🛠 Tech Stack

| Category | Technology |
|---|---|
| Framework | Flutter 3.x |
| Language | Dart 3.x |
| State Management | Provider |
| HTTP Client | Dio (with interceptors) |
| Local Storage | SharedPreferences |
| Navigation | Native Navigator |
| Notifications | flutter_local_notifications |
| Image Loading | cached_network_image |
| Date Formatting | intl |
| Fonts | Google Fonts (Poppins) |
| Payment (planned) | flutter_stripe |
| Push (planned) | firebase_messaging |
| Design | Material Design 3 |

---

## 📁 Project Structure

```
carmarket_mobile/
└── lib/
    ├── main.dart                          # App entry point, providers setup
    ├── config/
    │   ├── constants.dart                 # API URLs, keys, app constants
    │   └── theme.dart                     # Light/dark theme config
    ├── core/
    │   ├── services/
    │   │   ├── api_service.dart           # Dio HTTP client + interceptors
    │   │   ├── storage_service.dart       # SharedPreferences wrapper
    │   │   └── notification_service.dart  # Local notifications
    │   └── utils/
    │       └── mock_data.dart             # Mock car data for development
    ├── models/
    │   ├── user.dart
    │   ├── car.dart
    │   ├── reservation.dart
    │   ├── purchase.dart
    │   └── notification.dart
    ├── providers/
    │   ├── auth_provider.dart
    │   ├── car_provider.dart
    │   ├── reservation_provider.dart
    │   ├── purchase_provider.dart
    │   └── notification_provider.dart
    └── screens/
        ├── auth/
        │   ├── login_screen.dart
        │   └── register_screen.dart
        ├── home/
        │   └── home_screen.dart           # Main shell + bottom nav
        ├── cars/
        │   ├── car_detail_screen.dart
        │   └── car_filter_screen.dart
        ├── reservation/
        │   ├── reservation_screen.dart
        │   ├── my_reservations_screen.dart
        │   └── reservation_detail_screen.dart
        ├── purchase/
        │   ├── purchase_screen.dart
        │   ├── purchase_success_screen.dart
        │   ├── my_purchases_screen.dart
        │   └── purchase_detail_screen.dart
        └── notifications/
            └── notifications_screen.dart
```

---

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (>= 3.0.0)
- [Dart SDK](https://dart.dev/get-dart) (>= 3.0.0)
- [Android Studio](https://developer.android.com/studio) (for Android development)
- [VS Code](https://code.visualstudio.com/) with Flutter & Dart extensions (recommended editor)
- [Git](https://git-scm.com/)

### Verify Installation

```bash
flutter doctor
```

All checkmarks should be green (or at minimum Flutter SDK and Android toolchain).

---

## ⚙️ Environment Setup

### 1. Clone the repository

```bash
git clone https://github.com/your-username/carmarket-pro-frontend.git
cd carmarket-pro-frontend/carmarket_mobile
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure API URLs

Open `lib/config/constants.dart` and update the following:

```dart
// Android emulator (maps to your machine's localhost)
static const String baseUrl = 'http://10.0.2.2:3000/api';

// Physical device or deployed backend
// static const String baseUrl = 'https://your-backend-url.com/api';

// ML microservice
static const String mlApiUrl = 'http://10.0.2.2:8000';

// Stripe (when ready)
static const String stripePublishableKey = 'YOUR_STRIPE_PUBLISHABLE_KEY';
```

> **Note:** `10.0.2.2` is the Android emulator's alias for `localhost`. For a real device on the same network, use your machine's local IP (e.g., `192.168.x.x`).

---

## ▶️ Running the App

### Start an emulator

Open Android Studio → **Device Manager** → Start an emulator.

Or connect a physical Android device with USB Debugging enabled.

### Run the app

```bash
flutter run
```

### Hot reload vs Hot restart

```bash
# In the running terminal:
r   → Hot reload (preserves state, fast)
R   → Hot restart (full restart, use when adding new files)
q   → Quit
```

### Build APK

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

The APK will be at: `build/app/outputs/flutter-apk/app-release.apk`

---

## 🔌 API Integration

The app is currently running with **mock data**. When the backend is ready, replace the mock logic in each provider with real API calls.

### Auth endpoints expected

| Method | Endpoint | Description |
|---|---|---|
| POST | `/auth/register` | Register new user |
| POST | `/auth/login` | Login, returns JWT |

### Car endpoints expected

| Method | Endpoint | Description |
|---|---|---|
| GET | `/cars` | List all cars (with filters) |
| GET | `/cars/:id` | Get single car |

### Reservation endpoints expected

| Method | Endpoint | Description |
|---|---|---|
| GET | `/reservations` | Get user reservations |
| POST | `/reservations` | Create reservation |
| PUT | `/reservations/:id/cancel` | Cancel reservation |

### Purchase endpoints expected

| Method | Endpoint | Description |
|---|---|---|
| GET | `/purchases` | Get user purchases |
| POST | `/purchases` | Create purchase |

### ML prediction endpoint expected

| Method | Endpoint | Description |
|---|---|---|
| POST | `/predict` | Predict car price |

### Expected JWT format

```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "abc123",
    "name": "John Doe",
    "email": "john@example.com"
  }
}
```

### Switching from mock to real API

In each provider file, uncomment the API call block and remove the mock delay. Example in `reservation_provider.dart`:

```dart
// Replace this:
await Future.delayed(const Duration(seconds: 1)); // mock

// With this:
final response = await _apiService.post(
  AppConstants.reservationsEndpoint,
  data: { 'carId': car.id, ... },
);
```

---

## 📱 Screenshots

> *Screenshots will be added once the backend is connected and the app is running with real data.*

| Splash | Login | Home | Cars |
|---|---|---|---|
| 🖼️ | 🖼️ | 🖼️ | 🖼️ |

| Car Detail | Filters | Reservation | Purchase |
|---|---|---|---|
| 🖼️ | 🖼️ | 🖼️ | 🖼️ |

| My Reservations | My Purchases | Notifications | Profile |
|---|---|---|---|
| 🖼️ | 🖼️ | 🖼️ | 🖼️ |

---

## 👥 Team

| Name | Role |
|---|---|
| **[Your Name]** | Flutter Mobile + React Web Frontend |
| **[Teammate 1]** | Backend API |
| **[Teammate 2]** | ML Microservice / Admin Dashboard |

---

## 📄 License

This project was developed as part of the ENSI 2025 academic program.

---

<div align="center">
  <strong>CarMarket Pro — ENSI 2025</strong><br/>
  Built with ❤️ using Flutter
</div>
