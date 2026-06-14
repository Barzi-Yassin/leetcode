import 'dart:io';
import 'solution.dart';

void main() {
  final Solution solution = Solution();

  print('--- Parentheses Generator ---');
  print('Type "exit" to quit the program.\n');

  while (true) {
    stdout.write('Enter the number of pairs (n): ');
    final input = stdin.readLineSync();

    if (input == null) {
      break;
    }

    final trimmed = input.trim();
    if (trimmed.toLowerCase() == 'exit') {
      print('Goodbye!');
      break;
    }

    if (trimmed.isEmpty) {
      continue;
    }

    final n = int.tryParse(trimmed);
    if (n == null) {
      print('Invalid input. Please enter a valid integer.\n');
      continue;
    }

    if (n < 0) {
      print('Please enter a non-negative integer.\n');
      continue;
    }

    final result = solution.generateParenthesis(n);
    print('Result: $result\n');
  }
}
