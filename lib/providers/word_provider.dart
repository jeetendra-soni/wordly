import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/word.dart';

final dailyWordsProvider = StateNotifierProvider<DailyWordsNotifier, List<Word>>((ref) {
  return DailyWordsNotifier();
});

class DailyWordsNotifier extends StateNotifier<List<Word>> {
  DailyWordsNotifier() : super([]) {
    _loadDailyWords();
  }

  void _loadDailyWords() {
    state = [
      Word(
        id: '1',
        word: 'Serendipity',
        simpleMeaning: 'Finding something good without looking for it.',
        advancedMeaning: 'The occurrence and development of events by chance in a happy or beneficial way.',
        exampleSentence: 'The discovery of penicillin was a happy accident of serendipity.',
        synonyms: ['Chance', 'Fluke', 'Fortuity'],
        pronunciation: '/ˌserənˈdipədē/',
        date: DateTime.now(),
      ),
      Word(
        id: '2',
        word: 'Ephemeral',
        simpleMeaning: 'Lasting for a very short time.',
        advancedMeaning: 'Lasting for a very short time; transitory; short-lived.',
        exampleSentence: 'The beauty of sunset is ephemeral, lasting only a few minutes.',
        synonyms: ['Fleeting', 'Transient', 'Brief'],
        pronunciation: '/əˈfem(ə)rəl/',
        date: DateTime.now(),
      ),
      Word(
        id: '3',
        word: 'Luminous',
        simpleMeaning: 'Giving off light; bright.',
        advancedMeaning: 'Full of or shedding light; bright or shining, especially in the dark.',
        exampleSentence: 'The moon was a luminous disk in the night sky.',
        synonyms: ['Radiant', 'Glow', 'Brilliant'],
        pronunciation: '/ˈlo͞omənəs/',
        date: DateTime.now(),
      ),
      Word(
        id: '4',
        word: 'Eloquence',
        simpleMeaning: 'Fluent or persuasive speaking or writing.',
        advancedMeaning: 'The quality of delivering a clear, strong message.',
        exampleSentence: 'Her eloquence moved the entire audience to tears.',
        synonyms: ['Fluency', 'Articulacy', 'Diction'],
        pronunciation: '/ˈeləkwəns/',
        date: DateTime.now(),
      ),
      Word(
        id: '5',
        word: 'Nefarious',
        simpleMeaning: 'Wicked or criminal.',
        advancedMeaning: 'Action or activity that is wicked, villainous, or criminal.',
        exampleSentence: 'The hackers had a nefarious scheme to steal data.',
        synonyms: ['Evil', 'Sinful', 'Vile'],
        pronunciation: '/nəˈferēəs/',
        date: DateTime.now(),
      ),
    ];
  }
}