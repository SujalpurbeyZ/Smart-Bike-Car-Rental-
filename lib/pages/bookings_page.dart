import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  static const _bookings = [
    _Booking(
      vehicle: 'Hyundai Creta',
      location: 'Thamel, Kathmandu',
      dates: '12 - 14 Jan, 2027',
      price: 'NPR 9,000',
      image: 'assets/images/hyundai image.jpg',
      status: 'Upcoming',
      statusColor: AppColors.primarySoft,
      statusTextColor: AppColors.primary,
    ),
    _Booking(
      vehicle: 'TVS Apache',
      location: 'Lakeside, Pokhara',
      dates: '22 - 23 Dec, 2026',
      price: 'NPR 1,800',
      image: 'assets/images/bike images.jpg',
      status: 'Completed',
      statusColor: AppColors.background,
      statusTextColor: AppColors.primaryDark,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My bookings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const Text(
            'Keep track of your rides and upcoming trips.',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.route_rounded, color: Colors.white, size: 30),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your trips, all in one place',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'View pickup details and booking status below.',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recent trips',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                '${_bookings.length} bookings',
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._bookings.map(_bookingCard),
        ],
      ),
    );
  }

  Widget _bookingCard(_Booking booking) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    booking.image,
                    width: 92,
                    height: 82,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 92,
                      height: 82,
                      color: AppColors.primarySoft,
                      child: const Icon(Icons.directions_car),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.vehicle,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        booking.location,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: booking.statusColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          booking.status,
                          style: TextStyle(
                            color: booking.statusTextColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                  size: 17,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    booking.dates,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                Text(
                  booking.price,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Booking {
  const _Booking({
    required this.vehicle,
    required this.location,
    required this.dates,
    required this.price,
    required this.image,
    required this.status,
    required this.statusColor,
    required this.statusTextColor,
  });

  final String vehicle;
  final String location;
  final String dates;
  final String price;
  final String image;
  final String status;
  final Color statusColor;
  final Color statusTextColor;
}
