<div align="center">

# 🛍️ YallaGo (يلا جو) - Full-Featured E-Commerce App & Admin Panel

[![Flutter](https://img.shields.io/badge/Flutter-3.29-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.7-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Architecture](https://img.shields.io/badge/Architecture-Clean%20Architecture-00C853?style=for-the-badge)](https://bloclibrary.dev)
[![State Management](https://img.shields.io/badge/State%20Management-BLoC%20%26%20Riverpod-FF6F00?style=for-the-badge)](https://flutterbloc.dev)
[![Firebase](https://img.shields.io/badge/Firebase-FCM%20%26%20Firestore-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com)
[![REST API](https://img.shields.io/badge/REST%20API-DummyJSON-2196F3?style=for-the-badge)](https://dummyjson.com)

<p align="center">
  <b>A production-ready, cross-platform e-commerce ecosystem built with Flutter following Clean Architecture, BLoC state management, dynamic themes, Arabic/English localization, and role-based access control for Customers and Admins.</b>
</p>

---

</div>

## 📌 Project Overview

**YallaGo (يلا جو)** is a modern, responsive mobile e-commerce platform designed to deliver a seamless shopping experience for customers and a robust management portal for store administrators. Built from the ground up using **Clean Architecture** principles, the application decouples data logic, business logic, and UI components to ensure maintainability, scalability, and high performance.

---

## 📱 App Screenshots Gallery

### 🛍️ Customer Experience

| Storefront & Categories | Product Details & Features | Search & Filtering | Shopping Cart & Profile |
| :---: | :---: | :---: | :---: |
| <img src="App-ScreenShots/customer/Shot.png" width="220" alt="Customer Home" /> | <img src="App-ScreenShots/customer/Shot (1).png" width="220" alt="Product Details" /> | <img src="App-ScreenShots/customer/Shot (2).png" width="220" alt="Search & Filter" /> | <img src="App-ScreenShots/customer/Shot (3).png" width="220" alt="Cart & Settings" /> |

### 👑 Admin Control Panel

| Dashboard Analytics | Categories & Products CRUD | User Management & Notifications |
| :---: | :---: | :---: |
| <img src="App-ScreenShots/admin/Shot (4).png" width="220" alt="Admin Dashboard" /> | <img src="App-ScreenShots/admin/Shot (5).png" width="220" alt="Admin Products" /> | <img src="App-ScreenShots/admin/Shot (6).png" width="220" alt="Admin Users" /> |

---

## 🚀 Key Features

### 🛒 Customer Experience
* **Interactive Storefront**: Banners slider, hero sections, and thematic category grids.
* **Product Discovery & Search**: Instant real-time product search by title and filter by category.
* **Favourites & Shopping Cart**: Local caching using Hive for instant offline availability.
* **Dual Theme Support**: Built-in Dark Mode and Light Mode with system preferences auto-detection.
* **Multilingual Localization**: Seamless Arabic and English language toggling (`ar` / `en`).

### 👑 Admin Control Panel
* **Live Dashboard Metrics**: High-level store insights including total product counts, category counts, and registered users.
* **Full Product CRUD**: Add, edit, update, and delete store products with image upload support.
* **Full Category CRUD**: Create, edit, and remove store categories with automatic high-res imagery.
* **User Management**: View registered store users and perform account administration.
* **Broadcast Notifications**: Real-time push notifications management powered by Firebase Cloud Messaging & Firestore.

### 🔐 Authentication & Security
* **Role-Based Access Control (RBAC)**: Automatic screen and drawer routing depending on user role (`Admin` vs `Customer`).
* **Multi-Provider Auth**: Supports Email & Password registration/login as well as native Google Sign-In.

---

## 🏗️ Architecture & Tech Stack

The app adheres strictly to **Clean Architecture** with 3 distinct layers:

```
lib/
├── core/                       # Shared infrastructure & utilities
│   ├── app_cubit/              # Global application state
│   ├── common/                 # Reusable UI widgets, toasts, dialogs
│   ├── graph_ql/               # Dio Network layer & ApiService handlers
│   ├── language_settings/      # Internationalization (i18n) setup
│   ├── notifications/          # Firebase FCM & Local Notifications
│   ├── responsive_layout/      # Adaptive design breakpoints & builders
│   ├── service/di/             # GetIt Service Locator dependency injection
│   ├── service/shared_pref/    # SharedPreferences persistent key-value store
│   └── styles/theme/           # Material 3 light/dark color schemes & typography
└── yalla_go/features/          # Modular feature components
    ├── admin/                  # Add Categories, Add Products, Dashboard, Users
    ├── auth/                   # Authentication BLoCs, DataSources & Models
    └── customer/               # Home, Search, Cart, Favourites, Profile, Orders
```

### 🛠️ Technologies Used

* **Framework**: Flutter 3.x (Dart 3.x)
* **State Management**: Flutter BLoC / Cubit & Riverpod
* **Networking**: Dio with Custom Interceptors & Pretty Dio Logger
* **Dependency Injection**: GetIt (`sl` Service Locator)
* **Local Storage**: Hive DB & SharedPreferences
* **Backend Integration**: REST API (DummyJSON) & Firebase (FCM, Cloud Firestore)
* **UI Components**: Material 3, Shimmer Loading, Skeletonizer, Flutter SVG

---

## 💻 Getting Started

### Prerequisites

* [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>=3.0.0`)
* Android Studio or VS Code with Flutter extensions
* Connected Android/iOS device or Emulator

### Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/YourUsername/yalla_go_app.git
   cd yalla_go_app
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

---

## 🔑 Test Credentials

You can test both Customer and Admin features directly:

| Role | Email | Password | Access Level |
| :--- | :--- | :--- | :--- |
| **Admin** | `admin@mail.com` | `123456` | Full Access to Store & Admin Dashboard |
| **Customer** | `user@mail.com` | `123456` | Customer Storefront, Cart & Profile |
| **Google Sign-In** | Native One-Tap | - | Quick Customer Access |

---

## 🤝 Contact & Developer Profile

Developed by **Mohamed Nasr** — Passionate Mobile Application Engineer focused on crafting clean, high-performance Flutter applications.

* **GitHub**: [https://github.com/medonasr](https://github.com/Mohamednasr11)
* **LinkedIn**: [https://linkedin.com](www.linkedin.com/in/mohamed-nasr-eldeen-3057b8240)

---

<div align="center">
  <sub>Built with ❤️ using Flutter & Clean Architecture</sub>
</div>
