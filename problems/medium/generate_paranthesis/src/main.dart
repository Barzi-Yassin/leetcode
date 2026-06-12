import 'solution.dart';

void main() {
  Solution solution = Solution();

  print(solution.generateParenthesis(3));
  // Output: [((())), (()()), (())(), ()(()), ()()()]

  print(solution.generateParenthesis(1));
  // Output: [()]
}
