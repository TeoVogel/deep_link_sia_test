# SIA Deep Link Demo App

A Flutter demo application that demonstrates deep link support for Windows and macOS using the `uni_links` package. The app handles custom URL scheme `sia://` and displays query parameters in an alert dialog.

## Features

- Custom URL scheme: `sia://`
- Cross-platform support (Windows & macOS)
- Query parameter extraction and display
- Alert dialog showing deep link details
- Real-time deep link status display

## Setup Instructions

### Prerequisites

- Flutter SDK
- Dart SDK
- Platform-specific development environment (Windows SDK for Windows, Xcode for macOS)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd deep_link_sia_test
```

2. Install dependencies:
```bash
flutter pub get
```

### Platform Configuration

#### Windows Setup

1. **Register the URL scheme**: Import the registry file to register the `sia://` protocol:
   ```
   windows/register_sia_protocol.reg
   ```
   - Double-click the file to import it into Windows Registry
   - Update the path in the registry file to point to your built executable

2. **Build the Windows app**:
   ```bash
   flutter build windows
   ```

#### macOS Setup

1. **URL scheme registration**: The `sia://` scheme is automatically registered via `ios/Runner/Info.plist`

2. **Build the macOS app**:
   ```bash
   flutter build macos
   ```

## Usage

### Running the App

```bash
# For Windows
flutter run -d windows

# For macOS  
flutter run -d macos
```

### Testing Deep Links

1. **Standard format**: 
   ```
   sia://sia.test/?param1=value1&param2=value2
   ```

2. **From browser**: Enter the URL in any web browser

3. **From terminal/command prompt**:
   
   **Windows**:
   ```cmd
   start sia://sia.test/?name=John&age=30
   ```
   
   **macOS**:
   ```bash
   open "sia://sia.test/?name=John&age=30"
   ```

4. **Expected behavior**:
   - App launches (if not running) or comes to foreground
   - Alert dialog displays with:
     - Full URL received
     - Parsed query parameters
   - Main screen shows the latest deep link received

## App Structure

```
lib/
  main.dart           # Main app with deep link handling logic

ios/Runner/
  Info.plist          # macOS URL scheme registration

windows/
  register_sia_protocol.reg  # Windows URL scheme registration file
```

## Deep Link Handling Logic

The app uses the `uni_links` package to:

1. **Listen for incoming links** when the app is running
2. **Handle initial links** when the app is launched via deep link
3. **Parse query parameters** from the URL
4. **Display results** in an alert dialog over existing content

## Dependencies

- `flutter`: Flutter SDK
- `uni_links: ^0.5.1`: Deep link handling (Note: This package is discontinued but still functional. Consider migrating to `app_links` for new projects)

## Example Deep Links

```
sia://sia.test/?user=alice&token=abc123
sia://sia.test/?redirect=dashboard&theme=dark
sia://sia.test/?id=12345&action=view
```

## Troubleshooting

### Windows
- Ensure the registry file has the correct path to your executable
- Run as administrator if registry import fails
- Check Windows Event Viewer for application errors

### macOS
- Verify Info.plist is properly configured
- Check Console.app for system logs
- Ensure app is properly signed for distribution

## Known Limitations

- No error handling implemented (as per requirements)
- Android and iOS configurations not included (Windows/macOS only)
- Registry file requires manual path updates for Windows
