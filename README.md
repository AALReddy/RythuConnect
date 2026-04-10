# Rythu Connect

A Flutter application designed to connect farmers and empower agriculture through modern technology.

## Features

### 🎨 Beautiful UI with Farming Theme
- Stunning farming background image that captures the essence of agriculture
- Modern, responsive design with smooth animations
- Gradient overlays for better text readability
- Material Design 3 components

### 🔐 Authentication System
- **Welcome Screen**: Beautiful landing page with the farming background
- **Login Screen**: Email and password authentication with form validation
- **Signup Screen**: User registration with name, email, and password fields
- **Guest Mode**: Option to continue without authentication

### 🌾 Core Features
- **Listings**: Create and manage agricultural product listings
- **Storage Locator**: Find nearby storage facilities
- **Government Schemes**: Access information about agricultural schemes
- **Multi-language Support**: English and Telugu localization

## Getting Started

### Prerequisites
- Flutter SDK (^3.8.1)
- Dart SDK
- Android Studio / VS Code

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd rythu_connect
```

2. Install dependencies:
```bash
flutter pub get
```

3. Add your farming background image:
   - Place your `farming.jpeg` image in `assets/images/` directory
   - The image should be high quality and represent agricultural activities

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point and routing
├── screens/
│   ├── auth_screen.dart      # Welcome screen with login/signup
│   ├── login_screen.dart     # User login form
│   ├── signup_screen.dart    # User registration form
│   ├── onboarding_screen.dart
│   ├── create_listing_screen.dart
│   └── storage_locator_screen.dart
├── models/
│   ├── listing.dart
│   └── user.dart
├── providers/
│   └── app_providers.dart
└── l10n/                     # Localization files
    ├── app_en.arb
    └── app_te.arb
```

## Firebase Integration (Coming Soon)

The authentication screens are prepared for Firebase integration:

- Form validation is implemented
- Loading states are handled
- Error handling is in place
- Navigation flow is established

To add Firebase:
1. Add Firebase dependencies to `pubspec.yaml`
2. Configure Firebase project
3. Replace TODO comments with actual Firebase authentication calls

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License.

---

**Rythu Connect** - Connecting Farmers, Empowering Agriculture 🌱
