class SummaryItem {
  final int queestionIndex;
  final String questionText;
  final String correctAnswer;
  final String userAnswer;

  SummaryItem({
    required this.questionText,
    required this.correctAnswer,
    required this.userAnswer,
    required this.queestionIndex,
  });
}
