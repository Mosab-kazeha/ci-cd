import 'package:flutter_test/flutter_test.dart';
import 'package:tdd_methodology/logic/score_method.dart';

void main() {
  test("pure calculate method return an double Number", () {
    expect(
      calcaluteScore(allAsnwerCount: 10, marksForEachAnswer: [10,10,10,10,10]),
      isA<double>(),
    );
  });

  test("pure calculate method throw Excetion", () {
    expect(
      () => calcaluteScore(allAsnwerCount: -10, marksForEachAnswer: [10,10,10,10,10]),
      throwsException,
    );
  });

  test("calculate method should return positive number in any input", () {
    expect(calcaluteScore(marksForEachAnswer: [10,10,10,10,10], allAsnwerCount: 10), isA<double>());
  });

  test(
    "calculate method should return positive number in any input (test negavtive number)",
    () {
      expect(
        () => calcaluteScore(marksForEachAnswer: [10,10,10,10,10], allAsnwerCount: -10),
        throwsException,
      );
    },
  );

  test(
    "calculate method should return positive number in (Invalid Input correct more than all)",
    () {
     ()=> expect(calcaluteScore(marksForEachAnswer: [10,10,10,10,10], allAsnwerCount: 4), throwsException);
    },
  );

  test(
    "calculate method should return positive number in any input (correct Input)",
    () {
      expect(
        calcaluteScore(marksForEachAnswer: [10,10,10,10,10], allAsnwerCount: 10),
        isA<double>(),
      );
    },
  );
}
