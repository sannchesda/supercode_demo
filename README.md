# Supercode Demo - Flutter User Profile App

A Flutter application demonstrating clean architecture with GetX state management, focusing on user profile management functionality.

## 📱 Features Implemented

### Core Features
1. **User Profile Page (내정보)** - Main profile overview with navigation menu
2. **Edit User Information Page (기본정보)** - Comprehensive form for editing user details
3. **Password Change Page (비밀번호 설정)** - Secure password update functionality

### Key Functionality
- **Profile Image Management** - Camera and gallery integration with proper permissions
- **Form Validation** - Comprehensive validation for all input fields
- **Reactive UI** - Real-time updates using GetX Obx widgets
- **Permission Handling** - Native Android & iOS permission management
- **Navigation** - Clean routing between screens using GetX

## 🏗️ Architecture & Design Patterns

### GetX Architecture
The app follows GetX pattern with clear separation of concerns:

```
lib/
├── controllers/           # Business logic and state management
│   ├── home_controller.dart
│   ├── user_profile_controller.dart
│   ├── edit_user_info_controller.dart
│   ├── password_change_controller.dart
│   └── initial_binding.dart
├── views/                # UI layer
│   ├── user/
│   │   ├── user_info_page.dart
│   │   └── edit_user_info_page.dart
│   └── edit_password_page.dart
├── components/           # Reusable UI components
│   ├── custom_widgets.dart
│   └── customer_app_bar.dart
└── utils/               # Utilities and constants
    ├── color.dart
    └── constant.dart
```

### Controller Layer
- **UserProfileController**: Manages user profile data and navigation
- **EditUserInfoController**: Handles form validation and user data updates
- **PasswordChangeController**: Manages password change logic with validation
- **HomeController**: Extended with navigation methods

### View Layer
- All views use `Obx` widgets for reactive UI updates
- Consistent design following the provided Figma mockups
- Proper form validation with user feedback
- Loading states and error handling

## 🔐 Permission Management

### Android Permissions
- Camera access for profile photo capture
- Storage access for file uploads
- Photo library access for image selection

### iOS Permissions (Bonus Implementation)
- Enhanced permission handling with settings redirect
- Proper Info.plist configuration
- User-friendly permission denied messages

## 🎨 UI/UX Features

### Design Implementation
- **Pixel-perfect implementation** of provided Figma designs
- **Consistent typography** using system fonts
- **Color scheme** matching the brand guidelines
- **Responsive layout** adapting to different screen sizes

### User Experience
- **Loading indicators** during async operations
- **Success/error feedback** using snackbars
- **Form validation** with clear error messages
- **Smooth navigation** between screens

## 📋 Form Validation

### User Information Form
- **Name validation**: Required field
- **Email validation**: Email format checking
- **Phone validation**: Korean phone number format (010-0000-0000)
- **Portfolio upload**: File selection with permission handling

### Password Change Form
- **Current password**: Minimum 8 characters
- **New password**: Complex validation (letters, numbers, special characters)
- **Password confirmation**: Must match new password
- **Real-time validation** feedback

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS development setup (for iOS testing)

### Installation
1. Clone the repository
```bash
git clone <repository-url>
cd supercode_demo
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the application
```bash
flutter run
```

### Building
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 📱 Navigation Flow

```
Home Page
└── User Profile Page
    ├── Edit User Info Page
    └── Password Change Page
```

## � Coding Conventions

### Naming Rules
- **Classes & Widgets**: PascalCase (`HomePage`, `LoginController`)
- **Files & Variables**: lower_snake_case (`home_page.dart`, `user_name`)
- **File Extensions**: Use `.dart` only
- **Comments**: Add explanatory comments for complex logic in controllers

## �🔧 Technical Implementation

### State Management
- **GetX reactive variables**: All state managed with `.obs` variables
- **Obx widgets**: UI automatically updates when state changes
- **Controller binding**: Lazy initialization through InitialBinding

### Permission Handling
```dart
// Example: Camera permission with iOS enhancement
Future<bool> _requestCameraPermission() async {
  var status = await Permission.camera.status;
  if (status.isDenied) {
    status = await Permission.camera.request();
  }
  
  // iOS specific handling
  if (GetPlatform.isIOS && status.isPermanentlyDenied) {
    // Show settings redirect option
    return false;
  }
  
  return status.isGranted;
}
```

### Form Validation
```dart
// Example: Email validation
String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return '이메일을 입력해주세요';
  }
  if (!GetUtils.isEmail(value)) {
    return '올바른 이메일 형식을 입력해주세요';
  }
  return null;
}
```

