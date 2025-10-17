class Name {
  String? first;

  Name({this.first});

  factory Name.fromJson(Map<String, dynamic> json) =>
      Name(first: json['first'] as String?);

  Map<String, dynamic> toJson() => {'first': first};
}
