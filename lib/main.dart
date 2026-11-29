import 'package:flutter/material.dart';

void main() {
  runApp(const QenaRideApp());
}

class QenaRideApp extends StatelessWidget {
  const QenaRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QenaRide - قنا رايد',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D6E6E)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const RoleGateScreen(),
    );
  }
}

class RoleGateScreen extends StatelessWidget {
  const RoleGateScreen({super.key});

  void _openScreen(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('QenaRide — نقل قنا ونجع حمادي'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              const Icon(Icons.local_taxi, size: 72, color: Color(0xFF0D6E6E)),
              const SizedBox(height: 12),
              const Text(
                'أهلًا بك في QenaRide',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                'توصيل سريع وآمن بين قنا، نجع حمادي، قوص، فرشوط والمراكز المجاورة',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                icon: const Icon(Icons.person),
                label: const Text('الدخول كراكب (عميل)'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
                onPressed: () => _openScreen(context, const ClientScreen()),
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                icon: const Icon(Icons.drive_eta),
                label: const Text('الدخول كسائق (كابتن)'),
                style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
                onPressed: () => _openScreen(context, const DriverScreen()),
              ),
              const SizedBox(height: 14),
              TextButton.icon(
                icon: const Icon(Icons.admin_panel_settings),
                label: const Text('لوحة الإدارة والمتابعة'),
                onPressed: () => _openScreen(context, const AdminScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ClientScreen extends StatefulWidget {
  const ClientScreen({super.key});

  @override
  State<ClientScreen> createState() => _ClientScreenState();
}

class _ClientScreenState extends State<ClientScreen> {
  final TextEditingController _pickupController = TextEditingController();
  final TextEditingController _dropoffController = TextEditingController();
  String _statusMessage = 'جاهز لحجز رحلتك في محافظة قنا';

  void _requestRide() {
    final from = _pickupController.text.trim();
    final to = _dropoffController.text.trim();
    if (from.isEmpty || to.isEmpty) {
      setState(() {
        _statusMessage = 'من فضلك أدخل نقطة الانطلاق والوجهة أولًا';
      });
      return;
    }
    setState(() {
      _statusMessage = 'تم إرسال طلب الرحلة من "$from" إلى "$to" — جاري البحث عن سائق قريب...';
    });
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _dropoffController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('حجز رحلة — راكب')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _pickupController,
                decoration: const InputDecoration(
                  labelText: 'نقطة الانطلاق (مثال: نجع حمادي - المفارق)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _dropoffController,
                decoration: const InputDecoration(
                  labelText: 'الوجهة المطلوبة (مثال: قنا - وسط البلد)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _requestRide,
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(14)),
                child: const Text('تأكيد طلب الرحلة'),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    _statusMessage,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DriverScreen extends StatefulWidget {
  const DriverScreen({super.key});

  @override
  State<DriverScreen> createState() => _DriverScreenState();
}

class _DriverScreenState extends State<DriverScreen> {
  bool _isOnline = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('وضع السائق (كابتن)')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _isOnline ? Icons.radar : Icons.pause_circle_outline,
                  size: 64,
                  color: _isOnline ? Colors.green : Colors.grey,
                ),
                const SizedBox(height: 12),
                Text(
                  _isOnline ? 'أنت متصل الآن وتستقبل الطلبات' : 'أنت غير متصل حاليًا',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                SwitchListTile(
                  title: const Text('تفعيل استقبال الرحلات'),
                  value: _isOnline,
                  onChanged: (val) => setState(() => _isOnline = val),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إدارة النظام — QenaRide')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            Card(
              child: ListTile(
                leading: Icon(Icons.location_city),
                title: Text('نطاق التشغيل النشط'),
                subtitle: Text('قنا • نجع حمادي • قوص • فرشوط'),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.verified_user),
                title: Text('حالة بناء التطبيق'),
                subtitle: Text('إصدار الإنتاج عبر GitHub Actions'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
