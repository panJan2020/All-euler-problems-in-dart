int chainLength(int n) {
  int length = 1;
  while (n != 1) {
    if (n % 2 == 0) {
      n ~/= 2;
    } else {
      n = 3 * n + 1;
    }
    length += 1;
  }
  return length + 1;
}

void main() {
  int result = 0;
  int result_value = 0;
  for (int i = 2; i < 1000000; i++) {
    var len = chainLength(i);
    if (len > result_value) {
      result_value = len;
      result = i;
    }
  }
  print(result);
}
