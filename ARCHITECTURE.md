# Task Verification App - Architecture Overview

## Project Structure

```
lib/
├── core/
│   ├── constants/          # App-wide constants
│   ├── routing/            # Navigation configuration (GoRouter)
│   ├── theme/              # Material 3 theme configuration
│   └── utils/              # Utility functions
├── data/
│   ├── models/             # Data models (if different from entities)
│   ├── repositories/       # Data repositories (mock for MVP)
│   └── services/           # Business logic services
│       ├── camera_service.dart
│       ├── location_service.dart
│       ├── otp_service.dart
│       └── task_service.dart
├── domain/
│   ├── entities/           # Domain entities (Task, User, TaskProof)
│   └── enums/              # Domain enums (TaskStatus, UserRole, etc.)
└── presentation/
    ├── screens/
    │   ├── auth/           # Login/Role selection
    │   ├── manager/        # Manager screens
    │   └── staff/          # Staff screens
    ├── widgets/            # Reusable UI components
    └── providers/          # Riverpod state providers
```

## Architecture Pattern

**Clean Architecture** with clear separation of concerns:

1. **Domain Layer**: Pure business logic, entities, and enums
2. **Data Layer**: Repositories and services that implement domain contracts
3. **Presentation Layer**: UI, state management, and user interactions

## State Management

- **Riverpod**: Used for state management
- **Providers**: 
  - `authProvider`: Manages user authentication state
  - `taskServiceProvider`: Provides task service instance
  - `allTasksProvider`: Async provider for all tasks
  - `staffMembersProvider`: Async provider for staff list

## Task Lifecycle

```
CREATED → ASSIGNED → IN_PROGRESS → COMPLETED_PENDING_OTP → CLOSED
                                                              ↓
                                                          REOPENED
```

### State Transitions

- **CREATED**: Task is created by manager
- **ASSIGNED**: Task is assigned to staff member
- **IN_PROGRESS**: Staff starts task (photo + GPS captured)
- **COMPLETED_PENDING_OTP**: Staff completes task (photos + GPS), OTP generated
- **CLOSED**: Staff enters correct OTP, task is closed
- **REOPENED**: Manager can reopen closed tasks (future feature)

## Key Features

### Manager Flow
1. Login → Select Manager role
2. Dashboard → View all tasks
3. Create Task → Assign to staff
4. Task Detail → View proofs, OTP, timeline

### Staff Flow
1. Login → Select Staff role
2. Task List → View assigned tasks
3. Start Task → Capture arrival photo + GPS
4. Complete Task → Capture 1-3 completion photos + GPS
5. OTP Verification → Enter OTP to close task

## Services

### CameraService
- Handles live photo capture (camera only, no gallery)
- Uses `image_picker` package

### LocationService
- Captures GPS coordinates
- Requests location permissions
- Uses `geolocator` package

### OtpService
- Generates 6-digit OTP
- Validates OTP for task closure

### TaskService
- Orchestrates task operations
- Combines camera, location, and OTP services
- Manages task state transitions

## Data Persistence (MVP)

- **In-memory storage**: Tasks stored in `TaskRepository` list
- **Mock data**: Pre-populated with sample tasks and staff
- **Ready for backend**: Repository pattern allows easy API integration

## Navigation

- **GoRouter**: Declarative routing
- Routes:
  - `/login` - Login screen
  - `/manager/dashboard` - Manager dashboard
  - `/manager/create-task` - Create task
  - `/manager/task-detail/:taskId` - Task details
  - `/staff/tasks` - Staff task list
  - `/staff/start-task/:taskId` - Start task
  - `/staff/complete-task/:taskId` - Complete task
  - `/staff/otp-verification/:taskId` - OTP verification

## Security Features

1. **Photo Verification**: Only live camera capture allowed
2. **GPS Verification**: Automatic location capture
3. **OTP Verification**: Required for task closure
4. **Timestamp Tracking**: All actions are timestamped

## Future Enhancements

- Backend API integration
- Real authentication
- Push notifications
- Offline support
- Task reassignment
- Task comments/chat
- Photo gallery in task details
- Map view for locations
- Task filtering and search

