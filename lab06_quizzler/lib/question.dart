class Question {
  const Question({
    required this.topic,
    required this.text,
    required this.answer,
    required this.explanation,
  });

  final String topic;
  final String text;
  final bool answer;
  final String explanation;
}
