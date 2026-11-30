import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../theme/app_theme.dart';

class ClientRidesScreen extends StatefulWidget {
  final String clientName;

  const ClientRidesScreen({
    super.key,
    this.clientName = 'أهلاً بك',
  });

  @override
  State<ClientRidesScreen> createState() => _ClientRidesScreenState();
}

class _ClientRidesScreenState extends State<ClientRidesScreen> {
  final TextEditingController pickupController =
      TextEditingController(text: 'جاري تحديد موقعك بالـ GPS...');
  final TextEditingController dropoffController = TextEditingController();

  String selectedVehicle = 'عربية';
  bool isLocatingGps = true;

  final List<Map<String, dynamic>> offers = [
    {
      'captain': 'كابتن محمود حسن',
      'vehicle': 'عربية ملاكي',
      'rating': '4.9',
      'eta': '3 دقائق',
      'price': '35 ج.م',
    },
    {
      'captain': 'كابتن سيد أحمد',
      'vehicle': 'موتوسيكل',
      'rating': '4.8',
      'eta': 'دقيقتان',
      'price': '18 ج.م',
    },
    {
      'captain': 'كابتن كريم علي',
      'vehicle': 'توك توك',
      'rating': '4.7',
      'eta': '4 دقائق',
      'price': '15 ج.م',
    },
  ];

  @override
  void initState() {
    super.initState();
    _detectCurrentLocation();
    dropoffController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    pickupController.dispose();
    dropoffController.dispose();
    super.dispose();
  }

  Future<void> _detectCurrentLocation() async {
    setState(() {
      isLocatingGps = true;
      pickupController.text = 'جاري تحديد موقعك بالـ GPS...';
    });

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          isLocatingGps = false;
          pickupController.text = 'فعّل GPS أو اكتب نقطة الانطلاق';
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          isLocatingGps = false;
          pickupController.text = 'اكتب نقطة الانطلاق يدوياً';
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        isLocatingGps = false;
        pickupController.text =
            'موقعي (${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)})';
      });
    } catch (_) {
      setState(() {
        isLocatingGps = false;
        pickupController.text = 'موقعي الحالي - نجع حمادي';
      });
    }
  }

  void _openTripRequestScreen() {
    if (dropoffController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('من فضلك حدد وجهتك أولاً قبل طلب الرحلة.'),
          backgroundColor: AppColors.darkBlue,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TripRequestScreen(
          clientName: widget.clientName,
          pickup: pickupController.text.trim(),
          dropoff: dropoffController.text.trim(),
          vehicleType: selectedVehicle,
          offers: offers,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('QenaRide • مشاوير'),
          actions: [
            IconButton(
              onPressed: _detectCurrentLocation,
              tooltip: 'تحديد الموقع بالـ GPS',
              icon: const Icon(Icons.my_location),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryBlue, AppColors.accentBlue],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const UpperEgyptMascot(size: 62),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'أهلاً بك يا ${widget.clientName}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'تحديد مكانك بالـ GPS تلقائي ومشاويرك جاهزة في أي وقت.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'اختر وسيلة المشوار:',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _vehicleChip('عربية', Icons.directions_car),
                  const SizedBox(width: 8),
                  _vehicleChip('موتوسيكل', Icons.two_wheeler),
                  const SizedBox(width: 8),
                  _vehicleChip('توك توك', Icons.electric_rickshaw),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: pickupController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.my_location,
                          color: AppColors.primaryBlue,
                        ),
                        suffixIcon: isLocatingGps
                            ? const Padding(
                                padding: EdgeInsets.all(12),
                                child: SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                              )
                            : IconButton(
                                onPressed: _detectCurrentLocation,
                                icon: const Icon(
                                  Icons.refresh,
                                  color: AppColors.accentBlue,
                                ),
                              ),
                        labelText: 'نقطة الانطلاق (GPS تلقائي)',
                        filled: true,
                        fillColor: AppColors.scaffoldBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: dropoffController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.location_on,
                          color: AppColors.warmGold,
                        ),
                        labelText: 'إلى أين تريد الذهاب؟',
                        filled: true,
                        fillColor: AppColors.scaffoldBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              RoutePreviewCard(
                pickup: pickupController.text,
                dropoff: dropoffController.text,
                vehicleLabel: selectedVehicle,
                onOrderPressed: _openTripRequestScreen,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _vehicleChip(String label, IconData icon) {
    final isSelected = selectedVehicle == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedVehicle = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryBlue : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? AppColors.primaryBlue : Colors.grey.shade300,
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.primaryBlue,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RoutePreviewCard extends StatelessWidget {
  final String pickup;
  final String dropoff;
  final String vehicleLabel;
  final VoidCallback onOrderPressed;

  const RoutePreviewCard({
    super.key,
    required this.pickup,
    required this.dropoff,
    required this.vehicleLabel,
    required this.onOrderPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.lightBlue, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 120,
            width: double.infinity,
            child: CustomPaint(
              painter: _RoutePathPainter(),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'QenaRide • $vehicleLabel',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: AppColors.darkBlue,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            dropoff.trim().isEmpty
                ? '$pickup  ←  حدد الوجهة'
                : '$pickup  ←  ${dropoff.trim()}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: onOrderPressed,
              child: const Text(
                'اطلب',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoutePathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final start = Offset(w * 0.25, h * 0.22);
    final end = Offset(w * 0.78, h * 0.78);

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(
        w * 0.15,
        h * 0.55,
        w * 0.55,
        h * 0.45,
        end.dx,
        end.dy,
      );

    final linePaint = Paint()
      ..color = AppColors.primaryBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);

    canvas.drawCircle(start, 7, Paint()..color = AppColors.darkBlue);
    canvas.drawCircle(start, 3, Paint()..color = Colors.white);

    canvas.drawCircle(end, 8, Paint()..color = AppColors.accentBlue);
    canvas.drawCircle(end, 3.5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TripRequestScreen extends StatefulWidget {
  final String clientName;
  final String pickup;
  final String dropoff;
  final String vehicleType;
  final List<Map<String, dynamic>> offers;

  const TripRequestScreen({
    super.key,
    required this.clientName,
    required this.pickup,
    required this.dropoff,
    required this.vehicleType,
    required this.offers,
  });

  @override
  State<TripRequestScreen> createState() => _TripRequestScreenState();
}

class _TripRequestScreenState extends State<TripRequestScreen> {
  String? acceptedCaptain;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('طلب الرحلة • QenaRide'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.lightBlue, width: 2),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const UpperEgyptMascot(size: 62),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                acceptedCaptain != null
                                    ? 'تم تأكيد الرحلة مع $acceptedCaptain'
                                    : 'جاري البحث عن كباتن (${widget.vehicleType})...',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.darkBlue,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                acceptedCaptain != null
                                    ? 'الكابتن في طريقه إليك الآن.'
                                    : 'تم إرسال طلبك للكباتن القريبين من موقعك.',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (acceptedCaptain == null) ...[
                      const SizedBox(height: 12),
                      const LinearProgressIndicator(
                        color: AppColors.primaryBlue,
                        backgroundColor: AppColors.lightBlue,
                      ),
                    ],
                    const Divider(height: 24),
                    _infoRow(Icons.my_location, 'من:', widget.pickup),
                    const SizedBox(height: 8),
                    _infoRow(Icons.location_on, 'إلى:', widget.dropoff),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'عروض الكباتن للرحلة:',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 10),
              ...widget.offers.map((offer) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        child: Icon(Icons.local_taxi),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              offer['captain'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),
                            Text(
                              '${offer['vehicle']} • ★ ${offer['rating']} • يصل خلال ${offer['eta']}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            offer['price'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                          const SizedBox(height: 6),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                acceptedCaptain = offer['captain'];
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              minimumSize: Size.zero,
                            ),
                            child: const Text(
                              'قبول العرض',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.darkBlue,
                    side: const BorderSide(color: AppColors.primaryBlue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'إلغاء الطلب / تعديل الوجهة',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primaryBlue),
        const SizedBox(width: 8),
        Text(
          '$label ',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textMuted,
            fontSize: 13,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}
