class Country {
  final String name;
  final String iso31661;
  final int stationcount;

  Country({
    required this.name,
    required this.iso31661,
    required this.stationcount,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name'],
      iso31661: json['iso_3166_1'],
      stationcount: json['stationcount'],
    );
  }
}
