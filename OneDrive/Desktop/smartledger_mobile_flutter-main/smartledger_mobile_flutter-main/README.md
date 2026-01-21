# 📊 SmartLedger.AI Mobile

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.9.0-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.9.0-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-Proprietary-red)
![Version](https://img.shields.io/badge/Version-1.0.0-green)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Windows-lightgrey)

**AI-Powered Financial Intelligence Platform**

[Features](#-features) • [Architecture](#-architecture) • [Getting Started](#-getting-started) • [Documentation](#-documentation)

</div>

---

## 📖 About

SmartLedger.AI is a cutting-edge financial management platform that leverages artificial intelligence to provide real-time insights, automated auditing, and intelligent financial analytics. Built with Flutter for cross-platform compatibility, it offers a seamless experience across mobile and desktop devices.

### 🎯 Key Highlights

- **AI-Powered Insights**: Real-time financial intelligence and predictive analytics
- **Smart Auditing**: Automated compliance checking and anomaly detection
- **Multi-Platform**: Native performance on Android, iOS, and Windows
- **Clean Architecture**: Scalable, maintainable, and testable codebase
- **Modern UI/UX**: Intuitive interface with Material Design 3

---

## ✨ Features

### 🔐 Authentication & Security
- **OTP-Based Login**: Secure email-based authentication
- **Token Management**: Automatic token refresh and session handling
- **Route Guards**: Protected routes with authentication checks
- **Secure Storage**: Encrypted local data storage

### 📊 Dashboard & Analytics
- **Real-Time Metrics**: Live financial KPIs and performance indicators
- **Interactive Charts**: Beautiful visualizations with fl_chart
- **Multi-Tab Views**: Profitability, Liquidity, Efficiency, and Taxation insights
- **Smart Insights**: AI-generated recommendations and alerts

### 🏢 Company Management
- **Multi-Company Support**: Manage multiple business entities
- **GST Integration**: Automated GST number validation and tracking
- **Company Switching**: Seamless context switching between companies
- **Quick Add**: Fast company onboarding flow

### 🔗 Smart Integrations
- **Zoho Books**: Seamless accounting software integration
- **WhatsApp Business**: Direct communication channel
- **Extensible Architecture**: Easy to add new integrations
- **Real-Time Sync**: Automatic data synchronization

### 📱 User Experience
- **Responsive Design**: Optimized for all screen sizes
- **Dark Mode Ready**: Theme system prepared for dark mode
- **Offline Support**: Core functionality available offline
- **Fast Performance**: Optimized state management with BLoC

---

## 🏗️ Architecture

SmartLedger.AI follows **Clean Architecture** principles with a feature-based modular structure.

### 📁 Project Structure

```
lib/
├── core/                           # Shared across the app
│   ├── constants/                  # API, app, and route constants
│   ├── theme/                      # Colors, text styles, themes
│   ├── utils/                      # Validators, formatters, extensions
│   ├── error/                      # Error handling (exceptions, failures)
│   ├── network/                    # HTTP client and interceptors
│   ├── storage/                    # Local data persistence
│   ├── di/                         # Dependency injection (GetIt)
│   └── router/                     # Navigation and route guards
│
├── features/                       # Feature modules
│   ├── auth/                       # Authentication
│   │   ├── data/                   # Data sources, models, repositories
│   │   ├── domain/                 # Entities, use cases, interfaces
│   │   └── presentation/           # BLoC, screens, widgets
│   ├── dashboard/                  # Dashboard & analytics
│   ├── company/                    # Company management
│   └── insights/                   # AI insights
│
├── shared/                         # Reusable components
│   ├── widgets/                    # Common UI widgets
│   └── models/                     # Shared data models
│
└── main.dart                       # App entry point
```

### 🔄 Data Flow

```
UI (Widgets) 
    ↓
BLoC (State Management)
    ↓
Use Cases (Business Logic)
    ↓
Repository (Interface)
    ↓
Data Sources (API/Local)
```

### 🎨 Design Patterns

- **BLoC Pattern**: State management and business logic separation
- **Repository Pattern**: Data source abstraction
- **Dependency Injection**: Loose coupling with GetIt
- **Factory Pattern**: Object creation
- **Observer Pattern**: Reactive state updates

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK**: 3.9.0 or higher
- **Dart SDK**: 3.9.0 or higher
- **Android Studio** / **VS Code** with Flutter extensions
- **Git**: For version control

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/progton-tech/smartledger_mobile_flutter.git
   cd smartledger_mobile_flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For Android/iOS
   flutter run
   
   # For Windows
   flutter run -d windows
   
   # For specific device
   flutter devices
   flutter run -d <device-id>
   ```

### Configuration

Create a `.env` file in the root directory (optional):
```env
API_BASE_URL=https://be.smartledger.ai/api/v1
```

---

## 📦 Dependencies

### Core Dependencies
```yaml
flutter_bloc: ^9.1.1          # State management
get_it: ^9.2.0                # Dependency injection
dio: ^5.9.0                   # HTTP client
shared_preferences: ^2.5.4    # Local storage
equatable: ^2.0.8             # Value equality
dartz: ^0.10.1                # Functional programming
```

### UI Dependencies
```yaml
google_fonts: ^7.0.0          # Typography
fl_chart: ^1.1.1              # Charts and graphs
pinput: ^6.0.1                # OTP input
intl: ^0.20.2                 # Internationalization
```

---

## 🧪 Testing

### Run Tests
```bash
# Unit tests
flutter test

# Integration tests
flutter test integration_test/

# Coverage report
flutter test --coverage
```

### Test Structure
```
test/
├── unit/
│   ├── core/
│   ├── features/
│   └── shared/
├── widget/
└── integration/
```

---

## 📱 Building for Production

### Android
```bash
# Generate release APK
flutter build apk --release

# Generate App Bundle
flutter build appbundle --release
```

### iOS
```bash
# Build for iOS
flutter build ios --release
```

### Windows
```bash
# Build for Windows
flutter build windows --release
```

---

## 🎨 Theming & Customization

### Colors
All colors are defined in `lib/core/theme/app_colors.dart`:
```dart
AppColors.darkBlue      // Primary color
AppColors.orange        // Accent color
AppColors.successGreen  // Success states
```

### Text Styles
Typography is centralized in `lib/core/theme/app_text_styles.dart`:
```dart
AppTextStyles.h1        // Large headings
AppTextStyles.bodyLarge // Body text
AppTextStyles.button    // Button text
```

---

## 📚 Documentation

- **[Architecture Guide](./STRUCTURE_COMPLIANCE.md)**: Detailed architecture breakdown
- **[Release Notes](./RELEASE_NOTES_v1.0.0.md)**: Version history and changes
- **[API Documentation](https://be.smartledger.ai/docs)**: Backend API reference

---

## 🤝 Contributing

We welcome contributions! Please follow these guidelines:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Code Style
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `flutter analyze` before committing
- Write tests for new features
- Update documentation as needed

---

## 🐛 Bug Reports

Found a bug? Please open an issue with:
- **Description**: Clear description of the issue
- **Steps to Reproduce**: How to reproduce the bug
- **Expected Behavior**: What should happen
- **Actual Behavior**: What actually happens
- **Screenshots**: If applicable
- **Environment**: Flutter version, device, OS

---

## 📄 License

This project is proprietary software owned by **Progton Tech**.  
All rights reserved. Unauthorized copying or distribution is prohibited.

---

## 👥 Team

**Developed by Progton Technologies**

- **Project Lead**: Rayyan Khan
- **Email**: rayyan@progton.com
- **Team**: Talhah Asad, Armaan Khan, Mohammed Fawaz Sheriff, Habeeb Sait, Mohammed Suhel Abbas
- **Website**: [progton.com](https://progton.com)

---

## 🙏 Acknowledgments

- [Flutter Team](https://flutter.dev) for the amazing framework
- [BLoC Library](https://bloclibrary.dev) for state management
- [Dio](https://pub.dev/packages/dio) for HTTP client
- All open-source contributors

---

## 📞 Support

Need help? Reach out to us:

- **Email**: support@smartledger.ai
- **Website**: [smartledger.ai](https://smartledger.ai)
- **Documentation**: [docs.smartledger.ai](https://docs.smartledger.ai)

---

<div align="center">

**Made with ❤️ by Progton Tech**

⭐ Star us on GitHub — it motivates us a lot!

[Report Bug](https://github.com/progton-tech/smartledger_mobile_flutter/issues) • [Request Feature](https://github.com/progton-tech/smartledger_mobile_flutter/issues)

</div>
