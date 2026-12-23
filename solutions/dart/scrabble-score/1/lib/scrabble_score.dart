class Levels {
  const Levels(this.words, this.score);

  final List<String> words;
  final int score;
}

int score(String param) {
  const List<Levels> levelsWithScore = <Levels>[
    Levels(['A', 'E', 'I', 'O', 'U', 'L', 'N', 'R', 'S', 'T'], 1),
    Levels(['D', 'G'], 2),
    Levels(['B', 'C', 'M', 'P'], 3),
    Levels(['F', 'H', 'V', 'W', 'Y'], 4),
    Levels(['K'], 5),
    Levels(['J', 'X'], 8),
    Levels(['Q', 'Z'], 10),
  ];

  String letter = param.toUpperCase();
  int totalScore = 0;
  levelsWithScore.forEach((element) {
    for (String word in letter.split('')) {
      if (element.words.contains(word)) {
        totalScore += element.score;
      }
    }
  });
  return totalScore;
}
