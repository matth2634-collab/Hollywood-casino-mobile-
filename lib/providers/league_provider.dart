import 'package:flutter/material.dart';
import '../models/league_model.dart';
import '../models/team_model.dart';

class LeagueProvider with ChangeNotifier {
  List<LeagueModel> _userLeagues = [];
  List<LeagueModel> _publicLeagues = [];
  LeagueModel? _selectedLeague;
  bool _isLoading = false;
  String? _error;

  List<LeagueModel> get userLeagues => _userLeagues;
  List<LeagueModel> get publicLeagues => _publicLeagues;
  LeagueModel? get selectedLeague => _selectedLeague;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadUserLeagues(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Fetch from Firebase
      _userLeagues = [];
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load leagues: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadPublicLeagues(String sport) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Fetch public leagues from Firebase
      _publicLeagues = [];
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load public leagues: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectLeague(LeagueModel league) {
    _selectedLeague = league;
    notifyListeners();
  }

  Future<bool> createLeague(LeagueModel league) async {
    try {
      // TODO: Create league in Firebase
      _userLeagues.add(league);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to create league: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> joinLeague(String leagueId, String userId) async {
    try {
      // TODO: Add user to league
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to join league: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }
}
