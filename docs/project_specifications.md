# Project Specifications

## Overview
**Project Name:** flutter_application_1
**Version:** 1.0.0+1
**Description:** A 5-page Flutter application designed for tracking daily activities, viewing progress reports, and managing user settings.

## Tech Stack
- **Framework:** Flutter (SDK ^3.10.1)
- **Language:** Dart
- **State Management:** Provider (^6.0.5)
- **Charts:** fl_chart (^0.62.0)
- **Icons:** Cupertino Icons (^1.0.8)

## Architecture
The project follows a standard Flutter directory structure:

### `lib/`
- **`main.dart`**: The entry point of the application. Sets up the `MaterialApp`, `Theme`, and the main `HomeScreen` with the custom navigation bar.

### `lib/pages/`
Contains the main screens of the application:
1. **`DailyActivityPage`**: The central page for logging daily activities.
2. **`ProgressReportPage`**: Displays progress charts and statistics.
3. **`ItemSearchPage`**: Allows users to search for items.
4. **`UserSettingsPage`**: Manages user preferences and settings.
5. **Saved Items**: (Currently a placeholder) Displays saved items.

### `lib/widgets/`
Reusable UI components:
- **`CustomNavBar`**: A custom-painted navigation bar with a convex curve and a central Floating Action Button (FAB).
- **`CenterFab`**: (Deprecated/Legacy) Previous implementation of the center button.

### `lib/providers/`
State management logic:
- **`ActivityProvider`**: Manages the state of activities and application data.

### `lib/models/`
Data models used throughout the app.

## Features
- **Custom Navigation:** A unique, curved bottom navigation bar with 5 items.
- **Activity Tracking:** Log and monitor daily tasks.
- **Data Visualization:** View progress through charts (using `fl_chart`).
- **Theming:** Uses a `DeepPurple` seed color for a consistent theme.

## Future Improvements
- Implement "Saved Items" page functionality.
- Add persistent storage (e.g., Hive or SharedPreferences).
- Enhance "Item Search" with real data.
