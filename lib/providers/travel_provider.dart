import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/destination.dart';

class TravelProvider with ChangeNotifier {
  List<String> _likedDestinationIds = [];
  final Map<String, int> _ratings = {};
  ThemeMode _themeMode = ThemeMode.light;

  List<String> get likedDestinationIds => _likedDestinationIds;
  ThemeMode get themeMode => _themeMode;

  TravelProvider() {
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Load liked destinations
    _likedDestinationIds = prefs.getStringList('likedDestinations') ?? [];
    
    // Load theme
    final isDark = prefs.getBool('isDarkMode') ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    
    // Load ratings
    for (var dest in globalDestinations) { 
      final rating = prefs.getInt('rating_${dest.id}');
      if (rating != null) {
        _ratings[dest.id] = rating;
      }
    }
    notifyListeners();
  }

  void toggleLike(String id) async {
    if (_likedDestinationIds.contains(id)) {
      _likedDestinationIds.remove(id);
    } else {
      _likedDestinationIds.add(id);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('likedDestinations', _likedDestinationIds);
  }

  bool isLiked(String id) => _likedDestinationIds.contains(id);

  List<Destination> get likedDestinations {
    return globalDestinations.where((dest) => _likedDestinationIds.contains(dest.id)).toList();
  }

  void toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _themeMode == ThemeMode.dark);
  }

  int getRating(String id) => _ratings[id] ?? 0;

  void setRating(String id, int rating) async {
    _ratings[id] = rating;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('rating_$id', rating);
  }
}
