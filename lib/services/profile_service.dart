import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:profile_explorer_app_assignment/model/profile.dart';
import 'package:profile_explorer_app_assignment/utils/api_url.dart';

class ProfileService {
  Future<Profile> fetchProfileData() async {
    final response = await http.get(Uri.parse(userUrl()));
    final jsonData = jsonDecode(response.body);
    final data = Profile.fromJson(jsonData);
    return data;
  }
}
