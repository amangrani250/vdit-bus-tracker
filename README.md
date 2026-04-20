# College Bus Tracker 🚍

A premium, production-ready Flutter application for real-time college bus tracking powered by Supabase.

## 🚀 Features

- **Real-time Tracking**: Live GPS updates of college buses.
- **Role-Based Access**: Specialized dashboards for Admin, Drivers, and Students.
- **Dynamic Messaging**: Broadcast and direct messaging system.
- **Premium UI**: Modern design with animations, dark mode support, and smooth transitions.
- **Secure Architecture**: Row-Level Security (RLS) in Supabase.

## 🛠️ Technical Stack

- **Frontend**: Flutter (Riverpod for State Management, GoRouter for Navigation)
- **Backend**: Supabase (PostgreSQL, Auth, Realtime)
- **Maps**: Google Maps SDK

## 📋 Setup Instructions

### 1. Supabase Setup
- Create a new project on [Supabase](https://supabase.com/).
- Navigate to the SQL Editor.
- Copy the contents of `supabase_setup.sql` (found in the project root) and execute it.

### 2. Configure Environment Constants
Update `lib/core/constants/app_constants.dart` with your credentials:
```dart
static const String supabaseUrl = 'YOUR_SUPABASE_URL';
static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
```

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Code Generation
If you make changes to models, run the following:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Running the App
```bash
flutter run
```

## 📂 Project Structure

- `lib/core`: App themes, constants, and error handling.
- `lib/features`: Feature-based modular structure (Auth, Admin, Driver, Student).
- `lib/models`: Freezed data models.
- `lib/services`: Supabase, Location, and Notification services.
- `lib/shared`: Reusable widgets and animations.

## 📱 Role Details
- **Admin**: Manage buses, routes, and drivers.
- **Driver**: Start/End trips and share live location.
- **Student**: Track assigned bus in real-time on the map.

---
Built with ❤️ for Modern Campus Transit.
