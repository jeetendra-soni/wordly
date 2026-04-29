class Word {
  final String id;
  final String word;
  final String simpleMeaning;
  final String advancedMeaning;
  final String exampleSentence;
  final List<String> synonyms;
  final String pronunciation;
  final String? audioUrl;
  final DateTime date;

  Word({
    required this.id,
    required this.word,
    required this.simpleMeaning,
    required this.advancedMeaning,
    required this.exampleSentence,
    required this.synonyms,
    required this.pronunciation,
    this.audioUrl,
    required this.date,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      id: json['id'] as String,
      word: json['word'] as String,
      simpleMeaning: json['simpleMeaning'] as String,
      advancedMeaning: json['advancedMeaning'] as String,
      exampleSentence: json['exampleSentence'] as String,
      synonyms: List<String>.from(json['synonyms'] as List),
      pronunciation: json['pronunciation'] as String,
      audioUrl: json['audioUrl'] as String?,
      date: DateTime.parse(json['date'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'word': word,
      'simpleMeaning': simpleMeaning,
      'advancedMeaning': advancedMeaning,
      'exampleSentence': exampleSentence,
      'synonyms': synonyms,
      'pronunciation': pronunciation,
      'audioUrl': audioUrl,
      'date': date.toIso8601String(),
    };
  }
}