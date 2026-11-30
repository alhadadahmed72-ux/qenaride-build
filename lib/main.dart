import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/client_rides_screen.dart';
import 'screens/driver_rides_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const QenaRideApp());
}

class QenaRideApp extends StatelessWidget {
  const QenaRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QenaRide',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.blueTheme,
      home: const QenaRideEntryScreen(),
    );
  }
}

class QenaRideEntryScreen extends StatelessWidget {
  const QenaRideEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('QenaRide • مشاوير قنا'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.lightBlue, width: 2),
                ),
                child: Row(
                  children: const [
                    UpperEgyptMascot(size: 68),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'أهلاً بك في QenaRide',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBlue,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'اختر وضع التشغيل للبدء في المشاوير فوراً.',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ClientRidesScreen(clientName: 'أحمد'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                ),
                icon: const Icon(Icons.person_pin_circle),
                label: const Text(
                  'واجهة العميل (طلب مشوار)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DriverRidesScreen(
                        driverName: 'كابتن أحمد',
                        vehicleType: 'موتوسيكل',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentBlue,
                  minimumSize: const Size.fromHeight(54),
                ),
                icon: const Icon(Icons.two_wheeler),
                label: const Text(
                  'واجهة الكابتن (موتوسيكل / توك توك)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DriverRidesScreen(
                        driverName: 'كابتن أحمد',
                        vehicleType: 'عربية',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.darkBlue,
                  minimumSize: const Size.fromHeight(54),
                ),
                icon: const Icon(Icons.directions_car),
                label: const Text(
                  'واجهة الكابتن (عربية)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
