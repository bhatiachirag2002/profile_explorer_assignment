class Location {
  String? city;
  String? country;

  Location({this.city, this.country});

  factory Location.fromJson(Map<String, dynamic> json) => Location(
    city: json['city'] as String?,
    country: json['country'] as String?,
  );

  Map<String, dynamic> toJson() => {'city': city, 'country': country};
}
