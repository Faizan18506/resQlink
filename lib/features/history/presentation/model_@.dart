class BookingItem {
  final String title;
  final String name;
  final String date;
  final String time;
  final String iconPath;
  final double price;
  final double rating;

  BookingItem({
    required this.title,
    required this.name,
    required this.date,
    required this.time,
    required this.iconPath,
    required this.price,
    required this.rating,
  });
}

List<BookingItem> bookings = [
  BookingItem(
    title: 'Medical Emergency',
    name: 'John Doe',
    date: '26 Dec 2024',
    time: '2:00 PM',
    iconPath: 'assets/ambulance.png',
    price: 4500,
    rating: 4.9,
  ),
  BookingItem(
    title: 'Wheelchair Transport',
    name: 'Jane Smith',
    date: '27 Dec 2024',
    time: '4:30 PM',
    iconPath: 'assets/wheelchair_van.png',
    price: 3000,
    rating: 4.5,
  ),
  BookingItem(
    title: 'Stable Transport',
    name: 'Robert Brown',
    date: '28 Dec 2024',
    time: '10:00 AM',
    iconPath: 'assets/resq_cab.png',
    price: 2000,
    rating: 4.7,
  ),
];