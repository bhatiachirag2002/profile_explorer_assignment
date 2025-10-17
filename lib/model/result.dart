import 'dob.dart';
import 'location.dart';
import 'name.dart';
import 'picture.dart';

class Result {
  Name? name;
  Location? location;
  Dob? dob;
  Picture? picture;

  Result({this.name, this.location, this.dob, this.picture});

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    name: json['name'] == null
        ? null
        : Name.fromJson(json['name'] as Map<String, dynamic>),
    location: json['location'] == null
        ? null
        : Location.fromJson(json['location'] as Map<String, dynamic>),

    dob: json['dob'] == null
        ? null
        : Dob.fromJson(json['dob'] as Map<String, dynamic>),

    picture: json['picture'] == null
        ? null
        : Picture.fromJson(json['picture'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'name': name?.toJson(),
    'location': location?.toJson(),
    'dob': dob?.toJson(),
    'picture': picture?.toJson(),
  };
}
