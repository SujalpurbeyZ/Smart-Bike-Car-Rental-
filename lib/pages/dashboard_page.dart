
import 'package:material_ui/material_ui.dart';

import 'package:intl/intl.dart';

import '../widgets/bottom_navigation_widget.dart';
import '../widgets/vehicle_card.dart';
import 'explore_page.dart';
import 'bookings_page.dart';
import 'chat_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;
  String selectedCategory = 'All';

  String? selectedLocation;
  DateTime? selectedDate;

  final List<String> locations = [
    'Kathmandu, Nepal',
    'Pokhara, Nepal',
    'Chitwan, Nepal',
    'Lalitpur, Nepal',
    'Bhaktapur, Nepal',
    'Butwal, Nepal',
    'Janakpur, Nepal',
    'Biratnagar, Nepal',
  ];

  final List<String> categories = [
    'All',
    'Cars',
    'Bikes',
    'Scooters',
  ];

  final List<Map<String, String>> vehicles = [
    {
      'name': 'Hyundai Creta',
      'type': 'SUV • Automatic • 5 Seats',
      'price': 'Rs. 4500',
      'rating': '4.8',
      'category': 'Cars',
      'image':
          'https://img.magnific.com/free-vector/vintage-red-car-white-background_1308-103394.jpg?semt=ais_hybrid&w=740&q=80',
    },
    {
      'name': 'Toyota Fortuner',
      'type': 'SUV • Automatic • 7 Seats',
      'price': 'Rs. 6500',
      'rating': '4.9',
      'category': 'Cars',
      'image':
          'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800',
    },
    {
      'name': 'Royal Enfield',
      'type': 'Bike • Manual',
      'price': 'Rs. 1800',
      'rating': '4.7',
      'category': 'Bikes',
      'image':
          'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=800',
    },
    {
      'name': 'City Scooter',
      'type': 'Scooter • Automatic',
      'price': 'Rs. 1000',
      'rating': '4.6',
      'category': 'Scooters',
      'image':
          'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?w=800',
    },
  ];

  final List<Widget> pages = const [
    SizedBox.shrink(),
    ExplorePage(),
    BookingsPage(),
    ChatPage(),
    ProfilePage(),
  ];

  // DESTINATION SELECTION
  Future<void> selectLocation() async {
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        String searchText = '';

        return StatefulBuilder(
          builder: (context, setDialogState) {
            final filteredLocations = locations
                .where((location) => location
                    .toLowerCase()
                    .contains(searchText.toLowerCase()))
                .toList();

            return AlertDialog(
              title: const Text(
                'Select Destination',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              content: SizedBox(
                height: 350,
                width: double.maxFinite,
                child: Column(
                  children: [
                    TextField(
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: 'Search destination...',
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Color(0xFF537FC7),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onChanged: (value) {
                        setDialogState(() {
                          searchText = value;
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: filteredLocations.isEmpty
                          ? const Center(
                              child: Text('No locations found'),
                            )
                          : ListView.builder(
                              itemCount: filteredLocations.length,
                              itemBuilder: (context, index) {
                                final location =
                                    filteredLocations[index];

                                return ListTile(
                                  leading: const Icon(
                                    Icons.location_on,
                                    color: Color(0xFF537FC7),
                                  ),
                                  title: Text(location),
                                  onTap: () {
                                    Navigator.pop(
                                      dialogContext,
                                      location,
                                    );
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (!mounted) return;

    if (result != null) {
      setState(() {
        selectedLocation = result;
      });
    }
  }

  // PICKUP DATE SELECTION
  Future<void> selectPickupDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        const Duration(days: 365),
      ),
      helpText: 'Select Pickup Date',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF537FC7),
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (!mounted) return;

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  // SEARCH VEHICLES
  void searchVehicles() {
    if (selectedLocation == null || selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select destination and pickup date.',
          ),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() {
      selectedIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: selectedIndex == 0
          ? buildHomePage()
          : pages[selectedIndex],

      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget buildHomePage() {
    final filteredVehicles = selectedCategory == 'All'
        ? vehicles
        : vehicles
            .where((vehicle) =>
                vehicle['category'] == selectedCategory)
            .toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8EEFA),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.directions_car,
                    color: Color(0xFF537FC7),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back!',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        'Find your vehicle',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // LOCATION
            InkWell(
              onTap: selectLocation,
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: Color(0xFF537FC7),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      selectedLocation ?? 'Kathmandu, Nepal',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // SEARCH BOX
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  // DESTINATION
                  InkWell(
                    onTap: selectLocation,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.search,
                          color: Color(0xFF537FC7),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            selectedLocation ??
                                'Where do you want to go?',
                            style: TextStyle(
                              color: selectedLocation == null
                                  ? Colors.grey
                                  : Colors.black87,
                            ),
                          ),
                        ),
                        const Icon(Icons.keyboard_arrow_down),
                      ],
                    ),
                  ),

                  const Divider(height: 25),

                  // PICKUP DATE
                  InkWell(
                    onTap: selectPickupDate,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_month_outlined,
                        ),
                        const SizedBox(width: 10),
                        const Text('Pickup date'),
                        const Spacer(),
                        Text(
                          selectedDate == null
                              ? 'Select date'
                              : DateFormat('dd MMM yyyy')
                                  .format(selectedDate!),
                          style: const TextStyle(
                            color: Color(0xFF537FC7),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // SEARCH BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: searchVehicles,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF537FC7),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Search Vehicles'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // BANNER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF537FC7),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Explore Nepal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Choose your ride and enjoy your journey.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.directions_car,
                    color: Colors.white,
                    size: 55,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // CATEGORIES
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected =
                      selectedCategory == category;

                  return ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: const Color(0xFF537FC7),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : Colors.black87,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 22),

            // POPULAR VEHICLES
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Popular Vehicles',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      selectedIndex = 1;
                    });
                  },
                  child: const Text('See all'),
                ),
              ],
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 250,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filteredVehicles.length,
                itemBuilder: (context, index) {
                  final vehicle = filteredVehicles[index];

                  return VehicleCard(
                    name: vehicle['name']!,
                    type: vehicle['type']!,
                    price: vehicle['price']!,
                    rating: vehicle['rating']!,
                    image: vehicle['image']!,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
