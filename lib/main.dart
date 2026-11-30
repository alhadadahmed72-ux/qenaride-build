import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'models/trip_model.dart';
import 'screens/admin_screen.dart';
import 'screens/client_screen.dart';
import 'screens/driver_screen.dart';
import 'screens/role_gate_screen.dart';
import 'services/ride_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const QenaRideApp());
}

class QenaRideApp extends StatefulWidget {
  const QenaRideApp({super.key});

  @override
  State<QenaRideApp> createState() => _QenaRideAppState();
}

class _QenaRideAppState extends State<QenaRideApp> {
  final RideController controller = RideController();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        Widget homeWidget;
        String roleTitle = 'QenaRide | قنا رايد';

        if (controller.currentRole == UserRole.none) {
          homeWidget = RoleGateScreen(controller: controller);
        } else {
          Widget bodyScreen;
          if (controller.currentRole == UserRole.client) {
            roleTitle = 'قنا رايد • العميل';
            bodyScreen = ClientScreen(controller: controller);
          } else if (controller.currentRole == UserRole.driver) {
            roleTitle = 'قنا رايد • السائق';
            bodyScreen = DriverScreen(controller: controller);
          } else {
            roleTitle = 'قنا رايد • الإدارة';
            bodyScreen = AdminScreen(controller: controller);
          }

          homeWidget = Scaffold(
            appBar: AppBar(
              backgroundColor: const Color(0xFF0F766E),
              foregroundColor: Colors.white,
              title: Row(
                children: [
                  Text(roleTitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.circle,
                    size: 11,
                    color: controller.isServerConnected ? Colors.lightGreenAccent : Colors.amberAccent,
                  ),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: 'تبديل الحساب / تسجيل خروج',
                  icon: const Icon(Icons.logout),
                  onPressed: controller.logoutRole,
                ),
              ],
            ),
            body: bodyScreen,
          );
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'QenaRide | قنا رايد',
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
            useMaterial3: true,
          ),
          home: homeWidget,
        );
      },
    );
  }
}
