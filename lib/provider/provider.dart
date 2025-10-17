import 'package:flutter/material.dart';
import 'package:profile_explorer_app_assignment/model/profile.dart';
import 'package:profile_explorer_app_assignment/services/profile_service.dart';

class AppProvider extends ChangeNotifier {
  final ProfileService _service = ProfileService();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String _error = '';

  String get error => _error;

  final Set<String> _likedUsers = {};

  Set<String> get likedUsers => _likedUsers;

  Profile? profile;

  AppProvider() {
    getData();
  }

  Future<void> getData() async {
    _isLoading = true;
    notifyListeners();
    try {
      final result = await _service.fetchProfileData();
      profile = result;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleLike(String id) {
    if (_likedUsers.contains(id)) {
      _likedUsers.remove(id);
    } else {
      _likedUsers.add(id);
    }
    notifyListeners();
  }

  bool isLiked(String id) => _likedUsers.contains(id);
}
