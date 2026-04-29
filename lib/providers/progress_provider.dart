import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final progressProvider = StateNotifierProvider<ProgressNotifier, Set<String>>((ref) {
  return ProgressNotifier();
});

class ProgressNotifier extends StateNotifier<Set<String>> {
  ProgressNotifier() : super({}) {
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final learned = prefs.getStringList('learned_words') ?? [];
    state = learned.toSet();
  }

  Future<void> markAsLearned(String wordId) async {
    state = {...state, wordId};
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('learned_words', state.toList());
  }

  bool isLearned(String wordId) => state.contains(wordId);
}