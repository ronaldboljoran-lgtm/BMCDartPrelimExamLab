import 'dart:io';

void main() {
  const passingGrade = 60.0, maxScore = 100.0;
  const assignmentWeight = 0.2, midtermWeight = 0.3, finalExamWeight = 0.5;

  stdout.write('Enter student\'s name: ');
  String? name = stdin.readLineSync();

  double getScore(String label) {
    stdout.write('Enter $label score (0-$maxScore): ');
    try {
      double score = double.parse(stdin.readLineSync()!);
      if (score < 0 || score > maxScore) throw FormatException();
      return score;
    } catch (e) {
      print('Invalid input for $label. Program exiting.');
      exit(1);
    }
  }

  double a = getScore('Assignment'), m = getScore('Midterm'), f = getScore('Final Exam');
  double finalGrade = a * assignmentWeight + m * midtermWeight + f * finalExamWeight;
  String result = finalGrade >= passingGrade ? 'Passed' : 'Failed';

  print('\n--- Student Report ---');
  print('Name        : $name');
  print('Assignment  : ${a.toStringAsFixed(1)}');
  print('Midterm     : ${m.toStringAsFixed(1)}');
  print('Final Exam  : ${f.toStringAsFixed(1)}');
  print('Final Grade : ${finalGrade.toStringAsFixed(1)}');
  print('Result      : $result');
}
