class BloodBank {
  final String name;
  final String state;
  final String district;
  final String city;
  final String address;
  final String category;
  final String components;

  BloodBank({
    required this.name,
    required this.state,
    required this.district,
    required this.city,
    required this.address,
    required this.category,
    required this.components,
  });

  factory BloodBank.fromCsv(List<dynamic> row) {
    return BloodBank(
      name: row[1].toString(),
      state: row[2].toString(),
      district: row[3].toString(),
      city: row[4].toString(),
      address: row[5].toString(),
      category: row[18].toString(),
      components: row[19].toString(),
    );
  }
}
