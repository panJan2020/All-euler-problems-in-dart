bool is_palindromic(String text) {
  for (var i = 0; i < text.length / 2; i++) {
    if (text[i] != text[text.length - 1 - i]) {
      return false;
    }
  }
  return true;
}

void main() {
  var sum = 0;
  for (int i = 0; i < 1_000_000; i++) {
    if (is_palindromic(i.toString()) && is_palindromic(i.toRadixString(2))) {
      sum += i;
    }
  }
  print(sum);
}
