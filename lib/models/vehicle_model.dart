enum VehicleCategory { car, bike, scooter }

class Vehicle {
  final String id;
  final String name;
  final String description;
  final String pricePerDay;
  final double rating;
  final String imageUrl;
  final VehicleCategory category;
  final int seats;
  final String transmission;
  final String location;

  const Vehicle({
    required this.id,
    required this.name,
    required this.description,
    required this.pricePerDay,
    required this.rating,
    required this.imageUrl,
    required this.category,
    required this.seats,
    required this.transmission,
    required this.location,
  });

  static const List<Vehicle> sampleVehicles = [
    Vehicle(
      id: 'car-001',
      name: 'Hyundai Creta',
      description: 'SUV • Automatic • 5 seats',
      pricePerDay: '4,500',
      rating: 4.8,
      imageUrl: 'assets/images/hyundai image.jpg',
      category: VehicleCategory.car,
      seats: 5,
      transmission: 'Automatic',
      location: 'Thamel, Kathmandu',
    ),
    Vehicle(
      id: 'car-002',
      name: 'Toyota Fortuner',
      description: 'SUV • Automatic • 7 seats',
      pricePerDay: '6,500',
      rating: 4.9,
      imageUrl: 'assets/images/toyota images.jpg',
      category: VehicleCategory.car,
      seats: 7,
      transmission: 'Automatic',
      location: 'Lazimpat, Kathmandu',
    ),
    Vehicle(
      id: 'bike-001',
      name: 'TVS Apache',
      description: 'Bike • Manual',
      pricePerDay: '1,800',
      rating: 4.7,
      imageUrl: 'assets/images/bike images.jpg',
      category: VehicleCategory.bike,
      seats: 2,
      transmission: 'Manual',
      location: 'Thamel, Kathmandu',
    ),
    Vehicle(
      id: 'scooter-001',
      name: 'City Scooter',
      description: 'Scooter • Automatic',
      pricePerDay: '1,000',
      rating: 4.6,
      imageUrl: 'assets/images/scooters.png',
      category: VehicleCategory.scooter,
      seats: 2,
      transmission: 'Automatic',
      location: 'Boudha, Kathmandu',
    ),
  ];
}
