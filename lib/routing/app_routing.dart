
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:my_doctor_app/routing/router.dart';
import 'package:provider/provider.dart';
import '../providers/provider_init.dart';
import '../screens/splash_screen.dart';
import '../theme/app_theme.dart';
import 'app_pages.dart';

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

class AppRouting extends StatefulWidget {
  const AppRouting({Key? key}) : super(key: key);

  @override
  State<AppRouting> createState() => _AppRoutingState();
}

class _AppRoutingState extends State<AppRouting> {
  GoRouter? router;
  String initialRoute = AppPages.splashPath;
  AppUpdateInfo? _updateInfo;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _checkForAppUpdate();
      initialiseRouting();
    });
  }
  Future<void> _checkForAppUpdate() async {
    try {
      _updateInfo = await InAppUpdate.checkForUpdate();

      if (_updateInfo?.updateAvailability == UpdateAvailability.updateAvailable) {
        _showUpdateDialog();
      }
    } catch (e) {
      debugPrint('In-App Update check failed: $e');
    }
  }
  void _showUpdateDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: const Color(0xFFf4f6fa),
        title: const Row(
          children: [
            Icon(Icons.system_update, color: Colors.blueAccent),
            SizedBox(width: 10),
            Text(
              'Update Available',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: const Text(
          'A new version of My Doctor  is available.\nPlease update to continue.',
          style: TextStyle(fontSize: 14),
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                await InAppUpdate.performImmediateUpdate(); // 🔄 immediate update
              } catch (e) {
                debugPrint('Update failed: $e');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Update Now', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  initialiseRouting() async {
    initialRoute = AppPages.splashPath;
    if (mounted) router = buildRouter(context, initialRoute);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var loading = MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SizedBox(child: SplashScreen()),
      ),
    );

    if (initialRoute.isEmpty && router == null) return loading;
    if (router?.routerDelegate == null) return loading;

    return Provider(
      create: (context) => Theme.of(context),
      builder: (context, child) {
        return MultiProviderInitialise(
          child: MaterialApp.router(
            scaffoldMessengerKey: rootScaffoldMessengerKey,
            title: 'My Doctor',
            themeMode: ThemeMode.light,
            debugShowCheckedModeBanner: false,
            routeInformationProvider: router?.routeInformationProvider,
            routeInformationParser: router?.routeInformationParser,
            routerDelegate: router?.routerDelegate,
            theme: AppTheme.lightThemeData,
            darkTheme: AppTheme.darkThemeData,
            backButtonDispatcher: router?.backButtonDispatcher,
          ),
        );
      },
    );
  }
}

