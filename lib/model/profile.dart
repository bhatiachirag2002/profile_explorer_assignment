import 'result.dart';

class Profile {
  List<Result>? results;

  Profile({this.results});

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    results: (json['results'] as List<dynamic>?)
        ?.map((e) => Result.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'results': results?.map((e) => e.toJson()).toList(),
  };
}
