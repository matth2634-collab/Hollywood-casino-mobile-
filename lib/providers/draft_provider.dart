import 'package:flutter/material.dart';
import '../models/player_model.dart';

class DraftProvider with ChangeNotifier {
  List<PlayerModel> _availablePlayers = [];
  List<PlayerModel> _draftedPlayers = [];
  int _currentPickNumber = 1;
  String? _currentPickUserId;
  bool _isDraftActive = false;

  List<PlayerModel> get availablePlayers => _availablePlayers;
  List<PlayerModel> get draftedPlayers => _draftedPlayers;
  int get currentPickNumber => _currentPickNumber;
  String? get currentPickUserId => _currentPickUserId;
  bool get isDraftActive => _isDraftActive;

  void startDraft(List<PlayerModel> players) {
    _availablePlayers = List.from(players);
    _draftedPlayers = [];
    _currentPickNumber = 1;
    _isDraftActive = true;
    notifyListeners();
  }

  void draftPlayer(PlayerModel player, String userId) {
    if (_availablePlayers.contains(player)) {
      _availablePlayers.remove(player);
      _draftedPlayers.add(player);
      _currentPickNumber++;
      notifyListeners();
    }
  }

  void undoDraft() {
    if (_draftedPlayers.isNotEmpty) {
      final lastPicked = _draftedPlayers.removeLast();
      _availablePlayers.add(lastPicked);
      _currentPickNumber--;
      notifyListeners();
    }
  }

  void endDraft() {
    _isDraftActive = false;
    notifyListeners();
  }
}
