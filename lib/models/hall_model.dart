class Hall {
  String name;
  String image;
  double rating;
  double price;
  bool isBooked;

  Hall({
    required this.name,
    required this.image,
    required this.rating,
    required this.price,
    this.isBooked = false,
  });
}
