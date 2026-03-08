class Deal {
  final String id;
  final String businessId;
  final String businessName;
  final String title;
  final String description;
  final String discount;
  final DateTime expiryDate;

  Deal({
    required this.id,
    required this.businessId,
    required this.businessName,
    required this.title,
    required this.description,
    required this.discount,
    required this.expiryDate,
  });
}
