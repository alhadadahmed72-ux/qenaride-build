import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DriverRidesScreen extends StatefulWidget {
  final String driverName;
  final String vehicleType; // 'موتوسيكل' أو 'توك توك' أو 'عربية'

  const DriverRidesScreen({
    super.key,
    this.driverName = 'كابتن أحمد',
    this.vehicleType = 'موتوسيكل',
  });

  @override
  State<DriverRidesScreen> createState() => _DriverRidesScreenState();
}

class _DriverRidesScreenState extends State<DriverRidesScreen> {
  late String currentVehicle;
  bool isOnline = true;

  final List<Map<String, String>> trips = [
    {
      'status': 'مشوار جديد',
      'from': 'المفارق - نجع حمادي',
      'to': 'قرية هو',
      'fare': '20 ج.م',
    },
    {
      'status': 'في الطريق',
      'from': 'محطة القطار - نجع حمادي',
      'to': 'وسط المدينة',
      'fare': '15 ج.م',
    },
    {
      'status': 'مكتمل',
      'from': 'فرشوط',
      'to': 'نجع حمادي',
      'fare': '35 ج.م',
    },
  ];

  @override
  void initState() {
    super.initState();
    currentVehicle = widget.vehicleType;
  }

  @override
  Widget build(BuildContext context) {
    final bool isCar = currentVehicle == 'عربية';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('QenaRide • كابتن ($currentVehicle)'),
          actions: [
            Switch(
              value: isOnline,
              activeColor: Colors.white,
              activeTrackColor: AppColors.warmGold,
              onChanged: (val) => setState(() => isOnline = val),
            ),
          ],
        ),
        drawer: isCar ? _buildCarDrawer() : null,
        body: isCar ? _buildCarView() : _buildMotoOrTukTukView(),
      ),
    );
  }

  Widget _buildMotoOrTukTukView() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.lightBlue, width: 1.5),
          ),
          child: Row(
            children: [
              const UpperEgyptMascot(size: 56),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.driverName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.darkBlue,
                      ),
                    ),
                    Text(
                      isOnline
                          ? 'متصل وجاهز لاستقبال مشاوير $currentVehicle'
                          : 'غير متصل حالياً',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              DropdownButton<String>(
                value: currentVehicle,
                items: const [
                  DropdownMenuItem(value: 'موتوسيكل', child: Text('موتوسيكل')),
                  DropdownMenuItem(value: 'توك توك', child: Text('توك توك')),
                  DropdownMenuItem(value: 'عربية', child: Text('عربية')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => currentVehicle = val);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'مشاويري',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 10),
        ...trips.map((trip) {
          final status = trip['status']!;
          Color badgeColor = AppColors.primaryBlue;
          if (status == 'في الطريق') badgeColor = AppColors.warmGold;
          if (status == 'مكتمل') badgeColor = Colors.green.shade700;

          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: badgeColor.withOpacity(0.35), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeColor.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: badgeColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Text(
                      trip['fare']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBlue,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text('من: ${trip['from']}', style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 4),
                Text('إلى: ${trip['to']}', style: const TextStyle(fontSize: 13)),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCarView() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.lightBlue,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.map, size: 76, color: AppColors.primaryBlue),
              SizedBox(height: 8),
              Text(
                'خريطة تتبع الرحلة - عربية',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBlue,
                ),
              ),
              SizedBox(height: 140),
            ],
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const UpperEgyptMascot(size: 52),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.driverName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: AppColors.darkBlue,
                            ),
                          ),
                          const Text(
                            'الرحلة النشطة: المفارق ← قنا • ★ 4.9',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.call, color: AppColors.primaryBlue),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.chat, color: AppColors.accentBlue),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Drawer _buildCarDrawer() {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: AppColors.primaryBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const UpperEgyptMascot(size: 58),
                const SizedBox(height: 8),
                Text(
                  widget.driverName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const ListTile(
            leading: Icon(Icons.account_balance_wallet, color: AppColors.primaryBlue),
            title: Text('محفظتي'),
            trailing: Text('250 ج.م', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const ListTile(
            leading: Icon(Icons.history, color: AppColors.primaryBlue),
            title: Text('مشاويري'),
          ),
          const ListTile(
            leading: Icon(Icons.notifications, color: AppColors.primaryBlue),
            title: Text('الإشعارات'),
          ),
          const ListTile(
            leading: Icon(Icons.support_agent, color: AppColors.primaryBlue),
            title: Text('الدعم الفني'),
          ),
        ],
      ),
    );
  }
}
