# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [0726a4b] - 2026-12-31 14:51:00 IST

- **Progression**: `b8c0be2` --> `5cbe065` --> `0726a4b`
- **Old Commit Hash**: `b8c0be2`
- **New Commit Hash**: `0726a4b`
- **Timestamp (IST)**: `2026-12-31 14:51:00 IST`
- **Commit Message**: `complete leakalert app`

### Progression Summary
Updated test/leak_alert_test.dart to match the current five-tab navigation (Dashboard, Blueprint, Sensors, Alerts, Settings).
Updated the wide-screen sidebar test to verify the LeakAlert branding and Smart Water Valve ON/OFF controls.
Added a comprehensive unit test covering sensor add/remove, automatic valve shut-off on simulated leaks, theme persistence, and markAllAsRead().
Preserved all working features and the 2D technical blueprint design intact.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__09-00-00.log covers this session.
The updated log file was committed alongside the final LeakAlert test updates.
The commit includes Source-Code/test/leak_alert_test.dart and the updated log file.

---

## [b8c0be2] - 2026-12-31 14:43:39 IST

- **Progression**: `4e9c62b` --> `05231e5` --> `b8c0be2`
- **Old Commit Hash**: `4e9c62b`
- **New Commit Hash**: `b8c0be2`
- **Timestamp (IST)**: `2026-12-31 14:43:39 IST`
- **Commit Message**: `improve responsive design`

### Progression Summary
Wrapped the Smart Water Valve control card in LeakDashboardScreen with a LayoutBuilder so ON/OFF controls stack cleanly on mobile (< 520px).
Replaced the fixed Row header in LeakSensorsScreen with a responsive Wrap so the Add Sensor button wraps smoothly without overflowing.
Preserved ResponsiveShell breakpoints across mobile (NavigationBar), tablet (compact NavigationRail), and desktop (extended sidebar).
Maintained consistent spacing and centered max-width containers across all LeakAlert pages.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__09-00-00.log covers this session.
The updated log file was committed alongside the responsive design improvements.
The commit includes leak_dashboard_screen.dart, leak_sensors_screen.dart, and the updated log file.

---

## [4e9c62b] - 2026-12-31 14:40:24 IST

- **Progression**: `a3ccf18` --> `3c45cf3` --> `4e9c62b`
- **Old Commit Hash**: `a3ccf18`
- **New Commit Hash**: `4e9c62b`
- **Timestamp (IST)**: `2026-12-31 14:40:24 IST`
- **Commit Message**: `add sensors search and filters`

### Progression Summary
Added a search bar to LeakSensorsScreen for instant filtering by sensor ID, room, or floor.
Added responsive dropdown filters for Floor, Room (dynamically scoped to the selected floor), and Status (All, Online, Alert).
Added a Clear Filters button that resets search and dropdowns in one tap when any filter is active.
Displayed a helpful empty-state message when no sensors match the current search or filters.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__09-00-00.log covers this session.
The updated log file was committed alongside the sensor search and filter changes.
The commit includes leak_sensors_screen.dart and the updated log file.

---

## [a3ccf18] - 2026-12-31 14:36:35 IST

- **Progression**: `b86d39e` --> `4633ffa` --> `a3ccf18`
- **Old Commit Hash**: `b86d39e`
- **New Commit Hash**: `a3ccf18`
- **Timestamp (IST)**: `2026-12-31 14:36:35 IST`
- **Commit Message**: `add dark mode`

### Progression Summary
Added themeModeStorageKey to AppConstants and implemented loadThemeMode() and saveThemeMode() in LeakStorageService.
Updated LeakController.load() to restore the saved theme preference on startup and setThemeMode() to persist every change.
Added a Dark mode SwitchListTile in LeakSettingsScreen alongside the System/Light/Dark SegmentedButton selector.
Theme changes apply live across every page via LeakAlertApp with zero extra dependencies.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__09-00-00.log covers this session.
The updated log file was committed alongside the dark mode persistence changes.
The commit includes app_constants.dart, leak_controller.dart, leak_settings_screen.dart, leak_storage_service.dart, and the log file.

---

## [b86d39e] - 2026-12-31 14:32:48 IST

- **Progression**: `9191388` --> `89d2648` --> `b86d39e`
- **Old Commit Hash**: `9191388`
- **New Commit Hash**: `b86d39e`
- **Timestamp (IST)**: `2026-12-31 14:32:48 IST`
- **Commit Message**: `add setting page`

### Progression Summary
Added themeMode, pushAlerts, autoShutoff, and offlineBackup state and setters to LeakController.
Upgraded LeakSettingsScreen with a live System/Light/Dark SegmentedButton theme selector.
Wired Instant leak alerts, Auto shut-off valve, and Offline local backup toggles directly to controller behavior.
Added basic app information displaying the app name, tagline, version 1.0.0, and live local data counts.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__09-00-00.log and 2026-12-31__08-26-27.log cover this session.
The updated log files were committed alongside the settings page changes.
The commit includes leak_alert_app.dart, leak_controller.dart, leak_settings_screen.dart, and both log files.

---

## [9191388] - 2026-12-31 14:28:12 IST

- **Progression**: `f985642` --> `c015525` --> `9191388`
- **Old Commit Hash**: `f985642`
- **New Commit Hash**: `9191388`
- **Timestamp (IST)**: `2026-12-31 14:28:12 IST`
- **Commit Message**: `add notification center`

### Progression Summary
Added unreadCount, isReportRead(), markAsRead(), and markAllAsRead() to LeakController to power the in-app notification center.
Added a notification bell button with a live unread count Badge in the LeakDashboardScreen header bar.
Built a modal bottom sheet displaying leak warnings with red warning icons for open leaks and bold titles for unread items.
Added per-item Mark read (and tap-to-read) plus a Mark all read button while keeping the blue and white design consistent.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__08-26-27.log covers this session.
The file contains binary/control bytes and could not be rendered as plain text, so the commit diff was verified directly.
The commit includes leak_controller.dart, leak_dashboard_screen.dart, and the updated log file.

---

## [f985642] - 2026-12-31 14:25:06 IST

- **Progression**: `af92ec5` --> `e28e120` --> `f985642`
- **Old Commit Hash**: `af92ec5`
- **New Commit Hash**: `f985642`
- **Timestamp (IST)**: `2026-12-31 14:25:06 IST`
- **Commit Message**: `add smart valve control`

### Progression Summary
Added shared valveOpen state and setValveOpen() method to LeakController for live valve control across the app.
Updated setSensorStatus() so any simulated leak detection (Warning) automatically turns the water valve OFF.
Added a Smart Water Valve control card on LeakDashboardScreen with explicit ON and OFF buttons and live status text.
Synced the Water Valve summary card to reflect ON/OFF state immediately while keeping the blue and white design consistent.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__08-26-27.log covers this session.
The file contains binary/control bytes and could not be rendered as plain text, so the commit diff was verified directly.
The commit includes leak_controller.dart, leak_dashboard_screen.dart, and the updated log file.

---

## [af92ec5] - 2026-12-31 14:21:09 IST

- **Progression**: `7715f26` --> `064d585` --> `af92ec5`
- **Old Commit Hash**: `7715f26`
- **New Commit Hash**: `af92ec5`
- **Timestamp (IST)**: `2026-12-31 14:21:09 IST`
- **Commit Message**: `add alert history`

### Progression Summary
Upgraded LeakReportsScreen into a full Alert History page displaying stored leak events with their total count.
Added formatted date and time labels (YYYY-MM-DD HH:MM), location, and notes to each event card.
Added color-coded status badges with PulseIndicator (Open red, In Progress blue, Resolved green) and inline status updates.
Preserved status filter chips (All, Open, In Progress, Resolved) and existing SharedPreferences persistence.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__08-26-27.log covers this session.
The file contains binary/control bytes and could not be rendered as plain text, so the commit diff was verified directly.
The commit includes the updated leak_reports_screen.dart and the updated log file.

---

## [7715f26] - 2026-12-31 14:10:24 IST

- **Progression**: `a8b75a2` --> `13f8081` --> `7715f26`
- **Old Commit Hash**: `a8b75a2`
- **New Commit Hash**: `7715f26`
- **Timestamp (IST)**: `2026-12-31 14:10:24 IST`
- **Commit Message**: `add leak simulation`

### Progression Summary
Added setSensorStatus() to LeakController to update sensor status live and persist changes to local storage.
Added a Test Leak button on every sensor card in LeakSensorsScreen to simulate a leak and turn its status red immediately.
Toggled the button to a green Reset icon when a sensor is in Warning state so users can clear the simulated leak.
Synced status changes instantaneously across both the Sensors list and the 2D House Blueprint.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__08-26-27.log covers this session.
The file contains binary/control bytes and could not be rendered as plain text, so the commit diff was verified directly.
The commit includes leak_controller.dart, leak_sensors_screen.dart, and the updated log file.

---

## [a8b75a2] - 2026-12-31 14:08:23 IST

- **Progression**: `5e874b0` --> `cad87b6` --> `a8b75a2`
- **Old Commit Hash**: `5e874b0`
- **New Commit Hash**: `a8b75a2`
- **Timestamp (IST)**: `2026-12-31 14:08:23 IST`
- **Commit Message**: `save sensor data`

### Progression Summary
Added sensorsStorageKey in AppConstants to persist installed sensors using the existing shared_preferences package.
Implemented loadSensors() and saveSensors() in LeakStorageService with JSON serialization and proper empty-list handling.
Updated LeakController so load() restores saved sensors on app startup/refresh while falling back to defaults on first run.
Updated addSensor() and removeSensor() to automatically save sensor changes to local storage.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__08-26-27.log (982 bytes) covers this session.
It could not be read as plain text by the file reader due to binary/control bytes, so the commit diff was verified directly.
The commit includes the three updated Dart files for local sensor persistence and the updated log file.

---

## [5e874b0] - 2026-12-31 14:04:59 IST

- **Progression**: `a26f4c6` --> `d72795c` --> `5e874b0`
- **Old Commit Hash**: `a26f4c6`
- **New Commit Hash**: `5e874b0`
- **Timestamp (IST)**: `2026-12-31 14:04:59 IST`
- **Commit Message**: `add sensor details`

### Progression Summary
Made the small animated 2D sensor icon badges inside every room box on LeakBlueprintScreen clickable.
Added _showSensorDetailsSheet using showModalBottomSheet to open a clean Sensor Details panel.
Displayed Sensor ID, Room, Floor, Status (with PulseIndicator badge), and Last Activity in a responsive Wrap layout.
Kept the blue technical blueprint design consistent and easy to read with zero new dependencies.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__08-26-27.log (288 bytes) covers this session.
It records the request to make sensor icons clickable and show sensor ID, room, floor, status, and last activity in a details panel.
It also captures git add . and invoking the commit workflow with "add sensor details".
The logged actions match the updated leak_blueprint_screen.dart and log file included in this commit.

---

## [a26f4c6] - 2026-12-31 13:58:24 IST

- **Progression**: `e2e3e9a` --> `44f1c77` --> `a26f4c6`
- **Old Commit Hash**: `e2e3e9a`
- **New Commit Hash**: `a26f4c6`
- **Timestamp (IST)**: `2026-12-31 13:58:24 IST`
- **Commit Message**: `add sensor indicators`

### Progression Summary
Added compact animated 2D sensor icon badges inside every room box on LeakBlueprintScreen.
Used green (#22C55E) for safe/normal sensors, red (#EF4444) for leaks/warnings, and grey (#94A3B8) for offline/unmonitored rooms.
Paired each circular Icons.sensors badge with PulseIndicator so active sensors animate smoothly while offline rooms stay static.
Kept the blue technical blueprint layout clean, compact, and easy to read.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__08-26-27.log (158 bytes) covers this session.
It records the request to show small animated 2D sensor icons inside rooms using green for safe, red for leak, and grey for offline.
It also captures git add . and invoking the commit workflow with "add sensor indicators".
The logged actions match the updated leak_blueprint_screen.dart and log files included in this commit.

---

## [e2e3e9a] - 2026-12-31 13:27:53 IST

- **Progression**: `c9a57da` --> `41c35db` --> `e2e3e9a`
- **Old Commit Hash**: `c9a57da`
- **New Commit Hash**: `e2e3e9a`
- **Timestamp (IST)**: `2026-12-31 13:27:53 IST`
- **Commit Message**: `add sensor removal`

### Progression Summary
Centralized installed sensor state in LeakController with sensors, sensorsForRoom, addSensor, and removeSensor.
Added a red remove icon button and confirmation dialog on LeakSensorsScreen so users can safely remove installed sensors.
Connected LeakBlueprintScreen to LeakController via ListenableBuilder so adding or removing a sensor updates the blueprint immediately.
Wired the shared controller into both screens from LeakAlertApp with zero extra dependencies.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (2,814 bytes) covers this session.
It records the request to allow users to select and remove installed sensors with a confirmation message and update the blueprint immediately.
It also captures git add . and invoking the commit workflow with "add sensor removal".
The logged actions match the four updated Dart files and log file included in this commit.

---

## [c9a57da] - 2026-12-31 13:24:42 IST

- **Progression**: `a7a6986` --> `1428972` --> `c9a57da`
- **Old Commit Hash**: `a7a6986`
- **New Commit Hash**: `c9a57da`
- **Timestamp (IST)**: `2026-12-31 13:24:42 IST`
- **Commit Message**: `add sensors creation`

### Progression Summary
Converted LeakSensorsScreen to a StatefulWidget with a styled Add Sensor button wrapped in AnimatedTap.
Added an Install New Sensor dialog allowing users to choose a Floor, Room (filtered by floor), and Sensor Name.
Wired dialog submission to prepend newly installed sensors as Online with 100% battery and show a confirmation SnackBar.
Kept the responsive blue and white Material 3 design and PulseIndicator badges consistent.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (2,502 bytes) covers this session.
It records the request to add an Add Sensor button letting users select a floor, room, and sensor name to install a sensor.
It also captures git add . and invoking the commit workflow with "add sensors creation".
The logged actions match the updated leak_sensors_screen.dart and log file included in this commit.

---

## [a7a6986] - 2026-12-31 13:20:57 IST

- **Progression**: `2122f5b` --> `8e51fe3` --> `a7a6986`
- **Old Commit Hash**: `2122f5b`
- **New Commit Hash**: `a7a6986`
- **Timestamp (IST)**: `2026-12-31 13:20:57 IST`
- **Commit Message**: `improve blueprint design`

### Progression Summary
Upgraded LeakBlueprintScreen with crisp blue technical styling on a deep navy drafting background.
Added _BlueprintGridPainter to render a subtle 20px architectural grid behind the floor plan.
Added clean 2D wall borders, exterior window bars on top walls, and door opening markers on bottom walls.
Improved label contrast with bold uppercase room names paired with sensor IDs and pulsing status dots.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (2,289 bytes) covers this session.
It records the request to improve the blueprint with clean 2D walls, doors, windows, room labels, and blue technical styling.
It also captures git add . and invoking the commit workflow with "improve blueprint design".
The logged actions match the updated leak_blueprint_screen.dart and log file included in this commit.

---

## [2122f5b] - 2026-12-31 13:16:40 IST

- **Progression**: `aecfb09` --> `27fdbf4` --> `2122f5b`
- **Old Commit Hash**: `aecfb09`
- **New Commit Hash**: `2122f5b`
- **Timestamp (IST)**: `2026-12-31 13:16:40 IST`
- **Commit Message**: `add room interactions`

### Progression Summary
Upgraded the selected room details card in LeakBlueprintScreen so tapping any room shows structured sensor info.
Displayed Room name, Floor, Installed Sensor ID, and Sensor Status inside a clean responsive Wrap layout.
Added a color-coded status badge with PulseIndicator so Warning rooms highlight clearly when selected.
Added the reusable _DetailItem helper widget while keeping the blue and white Material 3 design consistent.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (1,988 bytes) covers this session.
It records the request to make every room clickable and show its name, floor, installed sensors, and sensor status when selected.
It also captures git add . and invoking the commit workflow with "add room interactions".
The logged actions match the updated leak_blueprint_screen.dart and log file included in this commit.

---

## [aecfb09] - 2026-12-31 13:06:13 IST

- **Progression**: `00f6b0b` --> `785a6ef` --> `aecfb09`
- **Old Commit Hash**: `00f6b0b`
- **New Commit Hash**: `aecfb09`
- **Timestamp (IST)**: `2026-12-31 13:06:13 IST`
- **Commit Message**: `add house room`

### Progression Summary
Updated LeakBlueprintScreen room assignments across Ground, First, and Second floors to include Kitchen, Bathroom, Bedroom, Living Room, and Utility Room.
Placed rooms logically on each floor while preserving existing sensor IDs and the warning indicator on the Kitchen.
Increased room label font size and weight (14px, w800) with two-line wrapping for clear readability.
Kept the responsive 2D top-view blueprint layout and blue/white design consistent.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (1,482 bytes) covers this session.
It records the request to add kitchen, bathroom, bedroom, living room, and utility room to suitable floors and show room names clearly.
It also captures git add . and invoking the commit workflow with "add house room".
The logged actions match the updated leak_blueprint_screen.dart and log file included in this commit.

---

## [00f6b0b] - 2026-12-31 13:03:09 IST

- **Progression**: `edbe9fe` --> `4aefd25` --> `00f6b0b`
- **Old Commit Hash**: `edbe9fe`
- **New Commit Hash**: `00f6b0b`
- **Timestamp (IST)**: `2026-12-31 13:03:09 IST`
- **Commit Message**: `add floor switching`

### Progression Summary
Replaced the floor selector ChoiceChips in LeakBlueprintScreen with clickable Ground Floor, First Floor, and Second Floor tabs.
Styled the TabBar inside a clean card with a primary blue pill indicator and white active text.
Wired each tab to smoothly display its own 2D top-view blueprint via AnimatedSwitcher.
Automatically updated the active room detail summary to match the selected floor.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (1,312 bytes) covers this session.
It records the request to add clickable Ground Floor, First Floor, and Second Floor tabs with each tab displaying its own blueprint.
It also captures git add . and invoking the commit workflow with "add floor switching".
The logged actions match the updated leak_blueprint_screen.dart and log file included in this commit.

---

## [edbe9fe] - 2026-12-31 12:59:35 IST

- **Progression**: `e1725e8` --> `5850417` --> `edbe9fe`
- **Old Commit Hash**: `e1725e8`
- **New Commit Hash**: `edbe9fe`
- **Timestamp (IST)**: `2026-12-31 12:59:35 IST`
- **Commit Message**: `creat three-floors blueprint`

### Progression Summary
Upgraded LeakBlueprintScreen into a clean 2D top-view house blueprint with Ground, First, and Second floors.
Added floor-switching ChoiceChips with AnimatedSwitcher transitions for smooth floor navigation.
Modeled simple proportional room shapes across all three floors with assigned sensor IDs and interactive selection.
Integrated PulseIndicator on room boxes and the detail card so warning zones pulse visibly.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (1,112 bytes) covers this session.
It records the request to create a clean 2D top-view house blueprint with Ground, First, and Second floors using simple room shapes.
It also captures git add . and invoking the commit workflow with "creat three-floors blueprint".
The logged actions match the updated leak_blueprint_screen.dart and log file included in this commit.

---

## [e1725e8] - 2026-12-31 12:55:46 IST

- **Progression**: `27a6fe6` --> `b7abde2` --> `e1725e8`
- **Old Commit Hash**: `27a6fe6`
- **New Commit Hash**: `e1725e8`
- **Timestamp (IST)**: `2026-12-31 12:55:46 IST`
- **Commit Message**: `add dashboard ststistics`

### Progression Summary
Updated LeakDashboardScreen summary cards to display realistic demo metrics for Total Sensors, Active Sensors, Leak Detected, and Water Valve status.
Converted LeakDashboardScreen to a StatefulWidget to support toggling the Water Valve between Open and Closed with AnimatedTap feedback.
Wired PulseIndicator to the Leak Detected card so active open leaks pulse visibly for immediate attention.
Preserved the responsive 4/2/1-column layout and consistent blue and white Material 3 theme.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (762 bytes) covers this session.
It records the request to add working dashboard cards for total sensors, active sensors, leak detected, and water valve status with realistic demo data.
It also captures git add . and invoking the commit workflow with "add dashboard ststistics".
The logged actions match the updated leak_dashboard_screen.dart and log file included in this commit.

---

## [27a6fe6] - 2026-12-31 12:50:30 IST

- **Progression**: `47522d1` --> `53377b2` --> `27a6fe6`
- **Old Commit Hash**: `47522d1`
- **New Commit Hash**: `27a6fe6`
- **Timestamp (IST)**: `2026-12-31 12:50:30 IST`
- **Commit Message**: `add 2d animations`

### Progression Summary
Added lightweight, smooth 2D animations using built-in Flutter widgets with zero new dependencies.
Created AnimatedTap for tactile button press scaling and PulseIndicator for looping ripple animations on active status dots.
Updated ResponsiveShell to use AnimatedSwitcher with a 240ms fade and subtle slide transition between screens.
Integrated PulseIndicator and AnimatedTap into LeakSensorsScreen and LeakDashboardScreen for live alert and sensor feedback.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (573 bytes) covers this session.
It records the request to add lightweight smooth 2D animations for buttons, page transitions, sensor indicators, and alert notifications.
It also captures git add . and invoking the commit workflow with "add 2d animations".
The logged actions match the two new animation widgets, three updated UI files, and log file included in this commit.

---

## [47522d1] - 2026-12-31 12:47:34 IST

- **Progression**: `54d32d6` --> `085d88a` --> `47522d1`
- **Old Commit Hash**: `54d32d6`
- **New Commit Hash**: `47522d1`
- **Timestamp (IST)**: `2026-12-31 12:47:34 IST`
- **Commit Message**: `add app navigation`

### Progression Summary
Added working navigation across five destinations: Dashboard, House Blueprint, Sensors, Alerts, and Settings.
Created LeakBlueprintScreen with selectable floor zones and sensor status indicators.
Created LeakSensorsScreen displaying connected detectors, battery health, and Online/Alert badges.
Created LeakSettingsScreen with notification and monitoring toggles while keeping the blue and white design consistent.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (406 bytes) covers this session.
It records the request to add working navigation for dashboard, house blueprint, sensors, alert, and settings with consistent design.
It also captures git add . and invoking the commit workflow with "add app navigation".
The logged actions match the three new screen files, updated leak_alert_app.dart, and log file included in this commit.

---

## [54d32d6] - 2026-12-31 12:41:48 IST

- **Progression**: `0da3992` --> `822961b` --> `54d32d6`
- **Old Commit Hash**: `0da3992`
- **New Commit Hash**: `54d32d6`
- **Timestamp (IST)**: `2026-12-31 12:41:48 IST`
- **Commit Message**: `add main dashboard`

### Progression Summary
Updated the LeakAlert theme to a modern blue and white Material 3 palette with clean white cards and subtle borders.
Upgraded ResponsiveShell with a white sidebar NavigationRail featuring a LeakAlert logo header on tablet/desktop and a bottom NavigationBar on mobile.
Redesigned LeakDashboardScreen with a persistent top header bar, blue gradient hero banner, and responsive 4/2/1-column summary cards.
Added a Recent Alerts card displaying the latest reports with color-coded status badges while keeping all existing code intact.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__07-08-39.log (241 bytes) covers this session.
It records the request to create a modern LeakAlert dashboard with a blue and white theme, sidebar navigation, header, and summary cards.
It also captures git add . and invoking the commit workflow with "add main dashboard".
The logged actions match the three updated Flutter UI files and two log files included in this commit.

---

## [0da3992] - 2026-12-31 12:18:12 IST

- **Progression**: `0ae9fa4` --> `0da3992`
- **Old Commit Hash**: `0ae9fa4`
- **New Commit Hash**: `0da3992`
- **Timestamp (IST)**: `2026-12-31 12:18:12 IST`
- **Commit Message**: `initial project setup`

### Progression Summary
Added the responsive LeakAlert Flutter app structure inside Source-Code/lib/ without deleting existing working code.
Created core constants, LeakReport model, SharedPreferences storage service, ChangeNotifier controller, and Material 3 light/dark theme.
Built a responsive navigation shell (NavigationBar on mobile, NavigationRail on wide screens) and four LeakAlert screens.
Added widget tests in Source-Code/test/leak_alert_test.dart while reusing existing dependencies.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__06-34-05.log (396 bytes) covers this session in VS Code on application.
It records the prompt requesting a clean responsive LeakAlert app structure reusing existing technologies without deleting working code.
It also shows the user running git add . and invoking the commit-progression-changelog-builder workflow with "initial project setup".
The logged actions match the 12 new LeakAlert source/test files and the log file included in this commit.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
