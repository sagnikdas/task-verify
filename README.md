# Task Verification & Activity Management System

A Flutter MVP application for building managers and field staff to manage tasks with photo proof, GPS capture, and OTP-based verification.

## Features

- **Manager Role**: Create tasks, assign to staff, view task details and OTP status
- **Staff Role**: Start tasks with photo/GPS, complete tasks with photos, verify with OTP
- **Task Lifecycle**: CREATED → ASSIGNED → IN_PROGRESS → COMPLETED_PENDING_OTP → CLOSED
- **Photo Verification**: Live camera capture only (no gallery)
- **GPS Tracking**: Automatic location capture
- **OTP Verification**: Secure task closure

## Architecture

- Clean Architecture with separation of concerns
- State Management: Riverpod
- Navigation: GoRouter
- Mock data repositories (ready for backend integration)

## Getting Started

1. Install dependencies:
```bash
flutter pub get
```

2. Run code generation (if using freezed):
```bash
flutter pub run build_runner build
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   ├── theme/
│   └── utils/
├── data/
│   ├── models/
│   ├── repositories/
│   └── services/
├── domain/
│   ├── entities/
│   └── enums/
└── presentation/
    ├── screens/
    │   ├── auth/
    │   ├── manager/
    │   └── staff/
    ├── widgets/
    └── providers/
```
