class Picture {
  String? large;

  Picture({this.large});

  factory Picture.fromJson(Map<String, dynamic> json) =>
      Picture(large: json['large'] as String?);

  Map<String, dynamic> toJson() => {'large': large};
}
