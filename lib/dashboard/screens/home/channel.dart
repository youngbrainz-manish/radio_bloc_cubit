class Channel {
  final String name;
  final String url;
  final String favicon;
  final String country;
  final String language;
  final int votes;

  Channel({
    required this.name,
    required this.url,
    required this.favicon,
    required this.country,
    required this.language,
    required this.votes,
  });

  factory Channel.fromJson(Map<String, dynamic> json) {
    return Channel(
      name: json['name'] ?? '',
      url: json['url'] ?? '',
      favicon: json['favicon'] ?? '',
      country: json['country'] ?? '',
      language: json['language'] ?? '',
      votes: json['votes'] ?? 0,
    );
  }
}
