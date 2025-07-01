// booking_data.dart
class BookingItem {
  final String title;
  final String name;
  final String date;
  final String time;
  final int price;
  final double rating;
  final String iconPath;

  BookingItem(this.title, this.name, this.date, this.time, this.price, this.rating, this.iconPath);
}

final List<BookingItem> bookings = [
  BookingItem("Medical Emergency", "Manjunath M", "Nov 12", "10:20 AM", 1400, 4.6, "assets/ambulance.png"),
  BookingItem("Security Emergency", "Prasad Kumar", "Nov 1", "12:00 PM", 500, 4.7, "assets/car-insurance.png"),
  BookingItem("Tow Truck", "Manjunath M", "Nov 12", "10:20 AM", 1400, 4.6, "assets/tow-truck.png"),
  BookingItem("Fire Emergency", "Manjunath M", "Nov 12", "10:20 AM", 1400, 4.6, "assets/firetruck_1.png"),
];
