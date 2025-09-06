double calcaluteScore({
  // required int correctAnswerCount,
  required int allAsnwerCount,
  required List<int> marksForEachAnswer,
}) {
  bool SHOULDALLBEMORETHANTHECORRECT = allAsnwerCount >= marksForEachAnswer.length;
  bool VALIDTYPECONDITION = allAsnwerCount > 0;

  if (!VALIDTYPECONDITION) {
    throw Exception();
  }
  if (!SHOULDALLBEMORETHANTHECORRECT) {
    throw Exception();
  }
  double score = 0;
  for (var i = 0; i < marksForEachAnswer.length; i++) {
    score = score + marksForEachAnswer[i];
  }
  score = score / allAsnwerCount;
  return score;
}
