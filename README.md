# Admin Dashboard

A comprehensive Flutter-based responsive admin dashboard application designed for web and mobile platforms. This project demonstrates modern UI/UX practices with a clean, professional interface for managing business operations.

## Overview

This is a fully functional admin dashboard built with Flutter that provides a responsive interface for desktop, tablet, and mobile devices. The application features a sleek dark theme with blue accents and includes multiple screens for managing various business operations.

## Features

### Core Features

- **Responsive Design**: Fully responsive UI that adapts seamlessly from mobile to desktop views
- **Dark Theme UI**: Modern dark theme with primary blue (#2697FF) and secondary colors
- **Multi-Screen Dashboard**: Multiple feature screens accessible via navigation menu
- **Drawer Navigation**: Mobile-friendly drawer for navigation
- **Sidebar Navigation**: Desktop-optimized sidebar menu

### Screen Modules

1. **Dashboard** - Main dashboard overview with analytics and key metrics
2. **Transactions** - Transaction management and history tracking
3. **Tasks** - Task management and tracking interface
4. **Documents** - Document management and storage
5. **Store** - Store/inventory management
6. **Notifications** - Notification center and alerts
7. **Profile** - User profile management
8. **Settings** - Application settings and preferences

## Project Structure

```
lib/
├── main.dart                    # Application entry point
├── constants.dart              # Application-wide constants and colors
├── responsive.dart             # Responsive design utilities
├── controllers/
│   └── MenuController.dart     # Menu state management
├── models/
│   ├── MyFiles.dart           # File model
│   └── RecentFile.dart        # Recent file model
├── screens/
│   ├── main/
│   │   ├── main_screen.dart   # Main screen router
│   │   ├── components/
│   │   │   └── side_menu.dart # Sidebar menu component
│   │   └── controllers/
│   │       └── AppMenuController.dart # App menu state
│   ├── dashboard/
│   │   └── dashboard_screen.dart
│   ├── features/
│   │   ├── documents/
│   │   ├── notification/
│   │   ├── profile/
│   │   ├── settings/
│   │   ├── store/
│   │   ├── task/
│   │   └── transaction/
│   └── shared/
│       └── info_card.dart     # Reusable info card component
├── shared/
│   └── info_card.dart         # Shared UI components
├── core/
│   ├── constants/             # Core constants
│   └── responsive/            # Responsive utilities
└── assets/
    ├── icons/                 # Application icons
    └── images/                # Application images
```

## Design System

### Color Palette

- **Primary Color**: `#2697FF` - Blue (accent color for interactions)
- **Secondary Color**: `#2A2D3E` - Dark gray (canvas/component background)
- **Background Color**: `#212332` - Very dark (main background)
- **Text Color**: White (on dark backgrounds)

### Typography

- **Font Family**: Poppins (Google Fonts)
- Consistent text theme applied across the application

### Spacing

- **Default Padding**: 16.0 dp (used throughout the application)

## Dependencies

```yaml
dependencies:
  flutter: SDK framework
  google_fonts: ^6.2.1 - Google Fonts integration
  flutter_svg: ^2.0.9 - SVG asset support
  path_drawing: ^1.0.1 - Path drawing utilities
  fl_chart: ^0.70.0 - Charts and graphs
  provider: ^5.0.0 - State management
```

## State Management

The application uses **Provider** for state management:

- `AppMenuController`: Manages the selected menu item and navigation state
- Implements `ChangeNotifier` for reactive updates

## Responsive Design

The application automatically adapts its layout based on screen size:

- **Mobile**: Uses a drawer menu accessed via hamburger icon
- **Tablet/Desktop**: Uses a fixed sidebar menu

Responsive utilities in `responsive.dart` detect device type and adjust layout accordingly.

## Getting Started

### Prerequisites

- Flutter SDK (>=2.17.0)
- Dart SDK (>=2.17.0)

### Installation

1. Clone the repository:

```bash
git clone https://github.com/yourusername/admin.git
cd admin
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the application:

```bash
flutter run -d chrome  # For web
flutter run            # For connected device/emulator
```

## Platform Support

- **Web** - Full web support via Chrome
- **Android** - Mobile and tablet support
- **iOS** - Mobile and tablet support
- **macOS** - Desktop support
- **Windows** - Desktop support
- **Linux** - Desktop support

## Architecture

The application follows a **layered architecture**:

1. **Presentation Layer**: Screens and UI components
2. **Business Logic Layer**: Controllers and state management
3. **Model Layer**: Data models and entities
4. **Utilities Layer**: Responsive design and constants

## Key Components

### MainScreen

The main router that handles navigation between different screens based on menu selection. Manages responsive layout (drawer for mobile, sidebar for desktop).

### SideMenu

Reusable sidebar/drawer component that displays navigation items and handles menu selection.

### AppMenuController

State management class that tracks the currently selected menu item and notifies listeners of changes.

### Responsive

Utility class providing breakpoints and helper methods to determine device type and adjust UI accordingly.

## Development

### Code Style

- Follows Dart style guide
- Uses linting rules defined in `analysis_options.yaml`
- Consistent naming conventions

### Building

Build for different platforms:

```bash
# Web
flutter build web

# Android
flutter build apk

# iOS
flutter build ios

# Desktop (Windows)
flutter build windows
```

## Future Enhancements

Potential features and improvements:

- API integration for real data
- Authentication/Login system
- Database integration
- Advanced filtering and search
- Export/Import functionality
- User role-based access control
- Real-time notifications
- Data visualization and analytics

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Flutter Web](https://flutter.dev/web)
- [Provider Package](https://pub.dev/packages/provider)
- [Google Fonts](https://fonts.google.com/)
- [FL Chart Documentation](https://pub.dev/packages/fl_chart)

## License

This project is open source and available under the MIT License.

## Author

Created as a responsive admin dashboard template for Flutter applications.

---

**Note**: This is a template/demo application. For production use, consider adding authentication, API integration, and additional security measures.
