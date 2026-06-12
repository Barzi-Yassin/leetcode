class Solution {
  List<String> generateParenthesis(int n) {
    List<String> result = [];

    void backtrack(String current, int open, int close) {
      // A complete valid combination
      if (current.length == 2 * n) {
        result.add(current);
        return;
      }

      // Add an opening parenthesis
      if (open < n) {
        backtrack(current + '(', open + 1, close);
      }

      // Add a closing parenthesis
      if (close < open) {
        backtrack(current + ')', open, close + 1);
      }
    }

    backtrack('', 0, 0);

    return result;
  }
}