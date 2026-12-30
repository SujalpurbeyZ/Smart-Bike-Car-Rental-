import 'package:material_ui/material_ui.dart';

import '../models/vehicle_model.dart';
import '../theme/app_colors.dart';

class BookingSearchCard extends StatelessWidget {
  final VehicleCategory selectedCategory;
  final ValueChanged<VehicleCategory> onCategoryChanged;

  final String location;
  final DateTime pickupDate;
  final TimeOfDay pickupTime;
  final DateTime returnDate;
  final TimeOfDay returnTime;

  final VoidCallback onLocationTap;
  final VoidCallback onPickupTap;
  final VoidCallback onReturnTap;
  final VoidCallback onSearch;

  const BookingSearchCard({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
    required this.location,
    required this.pickupDate,
    required this.pickupTime,
    required this.returnDate,
    required this.returnTime,
    required this.onLocationTap,
    required this.onPickupTap,
    required this.onReturnTap,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    const categories = [
      VehicleCategory.car,
      VehicleCategory.bike,
      VehicleCategory.scooter,
    ];

    const labels = ['Cars', 'Bikes', 'Scooters'];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(27),
      ),
      child: Column(
        children: [
          Row(
            children: List.generate(3, (index) {
              final active = selectedCategory == categories[index];

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 7),
                  child: GestureDetector(
                    onTap: () => onCategoryChanged(categories[index]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: active ? Colors.white : AppColors.primaryDark,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        labels[index],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: active ? AppColors.primary : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),

          const SizedBox(height: 14),

          // LOCATION
          InkWell(
            onTap: onLocationTap,
            borderRadius: BorderRadius.circular(15),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: AppColors.primary,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'PICKUP LOCATION',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          location,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.edit_location_alt_outlined),
                ],
              ),
            ),
          ),

          const SizedBox(height: 13),

          // DATE AND TIME
          Row(
            children: [
              Expanded(
                child: _DateTile(
                  label: 'PICKUP',
                  date: pickupDate,
                  time: pickupTime,
                  onTap: onPickupTap,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DateTile(
                  label: 'RETURN',
                  date: returnDate,
                  time: returnTime,
                  onTap: onReturnTap,
                ),
              ),
            ],
          ),

          const SizedBox(height: 17),

          // SEARCH BUTTON
          SizedBox(
            width: double.infinity,
            height: 53,
            child: ElevatedButton(
              onPressed: onSearch,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryLight,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Search vehicles',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  final String label;
  final DateTime date;
  final TimeOfDay time;
  final VoidCallback onTap;

  const _DateTile({
    required this.label,
    required this.date,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  '${date.day} ${months[date.month - 1]} · ${time.format(context)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Tap to change',
                style: TextStyle(fontSize: 9, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
