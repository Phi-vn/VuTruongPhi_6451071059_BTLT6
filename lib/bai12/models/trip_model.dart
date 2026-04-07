class TripModel {
  final String pickupLocation;
  final String destinationLocation;
  final String driverName;
  final String carPlate;
  final double price;

  TripModel({
    required this.pickupLocation,
    required this.destinationLocation,
    required this.driverName,
    required this.carPlate,
    required this.price,
  });
}
