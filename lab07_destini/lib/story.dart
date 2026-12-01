class Choice {
  const Choice({required this.text, required this.nextStory});

  final String text;
  final int nextStory;
}

class Story {
  const Story({
    required this.timeLeft,
    required this.title,
    required this.text,
    required this.choices,
  });

  final String timeLeft;
  final String title;
  final String text;
  final List<Choice> choices;
}
