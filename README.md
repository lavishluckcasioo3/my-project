# Router Manager App

Universal Router Manager - Manage your router from your phone.

## Features
- Auto Router Detection
- Router Brand Selection (Huawei, TP-Link, FiberHome, Tenda, ZTE, PTCL)
- Admin Login with Remember Me
- Connected Users List
- Block/Unblock Devices
- Change WiFi Password & SSID
- Reboot Router
- MAC Filtering
- Dark/Light Mode
- Session Management

## Tech Stack
- **Framework:** Flutter + Dart
- **State Management:** Provider
- **Local Storage:** Hive
- **HTTP Requests:** Dio
- **Router Parsing:** HTML Parser
- **Permissions:** Local Network + WiFi Access

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Build APK
flutter build apk --release
```

## Project Structure
```
lib/
├── main.dart
├── core/          # Constants, themes, utils, permissions
├── models/        # Data models
├── services/      # Network, storage, router handlers, parsers
├── providers/     # State management (Provider)
├── screens/       # UI screens
├── widgets/       # Reusable widgets
└── routes/        # App routing
```

## Supported Routers
| Brand | Login | Devices | Block | WiFi | Reboot |
|-------|-------|---------|-------|------|--------|
| Huawei | Done | Done | Done | Done | Done |
| TP-Link | Done | Done | Done | Done | Done |
| FiberHome | Done | WIP | WIP | WIP | WIP |
| Tenda | Done | WIP | WIP | WIP | WIP |
| ZTE | Done | WIP | WIP | WIP | WIP |
| PTCL | Done | WIP | WIP | WIP | WIP |

## App Flow
1. Splash Screen -> Detect WiFi
2. Router Brand Selection
3. Auto Detect Gateway IP
4. Admin Login
5. Dashboard
6. Manage Router (Devices, WiFi, Security)

## License
Private - All rights reserved.
