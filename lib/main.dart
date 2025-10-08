import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart';
import 'windows_url_registrar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIA Deep Link Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const DeepLinkHomePage(),
    );
  }
}

class DeepLinkHomePage extends StatefulWidget {
  const DeepLinkHomePage({super.key});

  @override
  State<DeepLinkHomePage> createState() => _DeepLinkHomePageState();
}

class _DeepLinkHomePageState extends State<DeepLinkHomePage> {
  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;
  String _latestLink = 'No deep link received yet';

  @override
  void initState() {
    super.initState();
    _initAppLinks();
  }

  Future<void> _initAppLinks() async {
    _appLinks = AppLinks();

    // Register URL scheme on Windows
    if (Platform.isWindows) {
      await WindowsUrlSchemeRegistrar.registerScheme('sia');
    }

    try {
      // Handle deep links when app is already running
      _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
        _handleDeepLink(uri.toString());
      });

      // Handle deep links when app is opened from closed state
      final Uri? initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        _handleDeepLink(initialUri.toString());
      }
    } catch (e) {
      // Handle exception by ignoring it (as requested - no error handling)
    }
  }

  void _handleDeepLink(String link) {
    setState(() {
      _latestLink = link;
    });

    // Parse the link as URI to extract query parameters
    final Uri uri = Uri.parse(link);
    final Map<String, String> queryParams = uri.queryParameters;
    final String queryString = queryParams.entries
        .map((entry) => '${entry.key}=${entry.value}')
        .join('\n');

    // Show alert dialog with query parameters
    if (mounted) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Deep Link Received'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Full URL: $link'),
                const SizedBox(height: 16),
                const Text('Query Parameters:'),
                const SizedBox(height: 8),
                Text(
                  queryParams.isEmpty
                      ? 'No query parameters found'
                      : queryString,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('SIA Deep Link Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Deep Link Status:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Latest Deep Link:',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  Text(_latestLink),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Instructions:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              '1. Test with: sia://sia.test/?param1=value1&param2=value2\n'
              '2. On Windows: Import the registry file from windows/register_sia_protocol.reg\n'
              '3. On macOS: The URL scheme is registered via Info.plist\n'
              '4. Open the link in a browser or use terminal/command prompt',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
