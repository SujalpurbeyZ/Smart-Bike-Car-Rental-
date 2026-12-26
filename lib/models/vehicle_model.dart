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
      description: 'Comfortable SUV for city and long trips',
      pricePerDay: '7500',
      rating: 4.8,
      imageUrl:
          'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=1000',
      category: VehicleCategory.car,
      seats: 5,
      transmission: 'Automatic',
      location: 'Thamel, Kathmandu',
    ),
    Vehicle(
      id: 'car-002',
      name: 'Toyota SUV',
      description: 'Spacious vehicle for family travel',
      pricePerDay: '9500',
      rating: 4.7,
      imageUrl:
          'https://images.unsplash.com/photo-1519641471654-76ce0107ad1b?w=1000',
      category: VehicleCategory.car,
      seats: 7,
      transmission: 'Automatic',
      location: 'Lazimpat, Kathmandu',
    ),
    Vehicle(
      id: 'bike-001',
      name: 'Royal Enfield Himalayan',
      description: 'Adventure motorcycle',
      pricePerDay: '3500',
      rating: 4.9,
      imageUrl:
          'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=1000',
      category: VehicleCategory.bike,
      seats: 2,
      transmission: 'Manual',
      location: 'Thamel, Kathmandu',
    ),
    Vehicle(
      id: 'bike-002',
      name: 'Street Motorcycle',
      description: 'Motorcycle for everyday rides',
      pricePerDay: '2500',
      rating: 4.6,
      imageUrl:
          'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?w=1000',
      category: VehicleCategory.bike,
      seats: 2,
      transmission: 'Manual',
      location: 'New Road, Kathmandu',
    ),
    Vehicle(
      id: 'scooter-001',
      name: 'City Scooter',
      description: 'Convenient scooter for city travel',
      pricePerDay: '1800',
      rating: 4.7,
      imageUrl:
          'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?w=1000',
      category: VehicleCategory.scooter,
      seats: 2,
      transmission: 'Automatic',
      location: 'Thamel, Kathmandu',
    ),
  ];
}
