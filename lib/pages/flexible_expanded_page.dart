import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Main ride discovery page shown after a successful login.
class FlexibleExpandedPage extends StatefulWidget {
  const FlexibleExpandedPage({super.key});

  @override
  State<FlexibleExpandedPage> createState() => _FlexibleExpandedPageState();
}

class _FlexibleExpandedPageState extends State<FlexibleExpandedPage> {
  static const _categories = ['All', 'Cars', 'Bikes', 'Scooters'];
  String _selectedCategory = 'All';

  static const _rides = [
    _Ride(
      name: 'Hyundai Creta',
      type: 'Cars',
      location: 'Thamel, Kathmandu',
      price: 'NPR 6,500',
      image: 'assets/images/hyundai image.jpg',
      icon: Icons.directions_car_outlined,
    ),
    _Ride(
      name: 'TVS Apache',
      type: 'Bikes',
      location: 'Lakeside, Pokhara',
      price: 'NPR 2,200',
      image: 'assets/images/bike images.jpg',
      icon: Icons.two_wheeler,
    ),
    _Ride(
      name: 'City Scooter',
      type: 'Scooters',
      location: 'Lazimpat, Kathmandu',
      price: 'NPR 1,200',
      image: 'assets/images/scooters.png',
      icon: Icons.two_wheeler,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final rides = _selectedCategory == 'All'
        ? _rides
        : _rides.where((ride) => ride.type == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildWelcome(),
                  const SizedBox(height: 20),
                  _buildSearch(),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Browse by category'),
                  const SizedBox(height: 12),
                  _buildCategories(),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Available rides'),
                  const SizedBox(height: 12),
                  ...rides.map(_buildRideCard),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        onTap: (index) {
          if (index != 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('This section is coming soon.')),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.directions_car_outlined, color: Colors.white),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sawari',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'Your next ride starts here',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Notifications',
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('You’re all caught up.')),
          ),
          icon: const Icon(Icons.notifications_none),
        ),
      ],
    );
  }

  Widget _buildWelcome() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Find your ride',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 6),
        Text(
          'Choose a car, bike, or scooter for your next trip.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildSearch() {
    return TextField(
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search by ride or location',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final selected = category == _selectedCategory;
          return ChoiceChip(
            label: Text(category),
            selected: selected,
            onSelected: (_) => setState(() => _selectedCategory = category),
            selectedColor: AppColors.primary,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              color: selected ? AppColors.surface : AppColors.textPrimary,
            ),
            showCheckmark: false,
          );
        },
      ),
    );
  }

  Widget _buildRideCard(_Ride ride) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 175,
            width: double.infinity,
            child: Image.asset(ride.image, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ride.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 15,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              ride.location,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(ride.icon, size: 16, color: AppColors.primary),
                          const SizedBox(width: 5),
                          Text(
                            ride.type,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      ride.price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const Text(
                      'per day',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Ride {
  const _Ride({
    required this.name,
    required this.type,
    required this.location,
    required this.price,
    required this.image,
    required this.icon,
  });

  final String name;
  final String type;
  final String location;
  final String price;
  final String image;
  final IconData icon;
}
