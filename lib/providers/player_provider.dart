import 'package:flutter/material.dart';
import '../models/player_model.dart';

class PlayerProvider with ChangeNotifier {
  List<PlayerModel> _allPlayers = [];
  List<PlayerModel> _filteredPlayers = [];
  bool _isLoading = false;
  String? _error;

  List<PlayerModel> get allPlayers => _allPlayers;
  List<PlayerModel> get filteredPlayers => _filteredPlayers;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadPlayers({String sport = 'NFL'}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Load from sports API (ESPN, StatsBomb)
      _allPlayers = [];
      _filteredPlayers = _allPlayers;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load players: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchPlayers(String query) {
    if (query.isEmpty) {
      _filteredPlayers = _allPlayers;
    } else {
      _filteredPlayers = _allPlayers
          .where((p) =>
              p.name.toLowerCase().contains(query.toLowerCase()) ||
              p.nflTeam.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void filterByPosition(String position) {
    if (position.isEmpty) {
      _filteredPlayers = _allPlayers;
    } else {
      _filteredPlayers =
          _allPlayers.where((p) => p.position == position).toList();
    }
    notifyListeners();
  }

  void filterByTeam(String team) {
    if (team.isEmpty) {
      _filteredPlayers = _allPlayers;
    } else {
      _filteredPlayers =
          _allPlayers.where((p) => p.nflTeam == team).toList();
    }
    notifyListeners();
  }

  PlayerModel? getPlayerById(String id) {
    try {
      return _allPlayers.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  List<PlayerModel> getPlayersByPosition(String position) {
    return _allPlayers.where((p) => p.position == position).toList();
  }

  List<PlayerModel> getHealthyPlayers() {
    return _allPlayers.where((p) => p.isSafe()).toList();
  }
}
