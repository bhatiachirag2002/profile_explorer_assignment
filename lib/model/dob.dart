class Dob {
  int? age;

  Dob({this.age});

  factory Dob.fromJson(Map<String, dynamic> json) =>
      Dob(age: json['age'] as int?);

  Map<String, dynamic> toJson() => {'age': age};
}
