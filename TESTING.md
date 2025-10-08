# Deep Link Testing Instructions

## Platform Support Status

### Windows
✅ **Full Support**: The uni_links package supports Windows
- Registry file provided: `windows/register_sia_protocol.reg`
- URL scheme registration via Windows Registry
- Deep links should work as expected

### macOS  
⚠️ **Limited Support**: The uni_links package has limited/no macOS desktop support
- Info.plist configured for URL scheme registration
- The app can be registered to handle `sia://` URLs through Info.plist
- However, uni_links plugin may not capture the deep links properly on macOS desktop

## Testing Steps

### Windows Testing
1. Build the Windows application:
   ```bash
   flutter build windows
   ```

2. Import the registry file:
   - Navigate to `windows/register_sia_protocol.reg`
   - Update the path to point to your built executable
   - Double-click to import into Windows Registry

3. Test deep link:
   ```cmd
   start "sia://sia.test/?param1=value1&param2=value2"
   ```

### macOS Testing
1. Build the macOS application:
   ```bash
   flutter build macos
   ```

2. Test deep link:
   ```bash
   open "sia://sia.test/?param1=value1&param2=value2"
   ```

**Note**: Due to uni_links limitations on macOS desktop, the deep link may launch the app but may not be captured by the Flutter code. This is a known limitation of the uni_links package.

## Alternative Solutions

For better macOS support, consider:
1. **app_links package**: The newer replacement for uni_links with better desktop support
2. **Custom implementation**: Using platform channels for macOS-specific deep link handling
3. **url_launcher**: For launching deep links from within the app

## App Features Implemented

✅ Flutter app with SIA deep link support
✅ Query parameter extraction and display  
✅ Alert dialog showing deep link details
✅ Cross-platform configuration (Windows & macOS)
✅ Real-time deep link status display
✅ Windows registry file for URL scheme registration
✅ macOS Info.plist configuration

## Known Limitations

- uni_links package has limited macOS desktop support
- Windows requires manual registry import
- No error handling implemented (as per requirements)
- Package is discontinued (replaced by app_links)