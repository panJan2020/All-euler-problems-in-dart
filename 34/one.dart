final List<int> factorials = [1, 1, 2, 6, 24, 120, 720, 5040, 40320, 362880];

bool isGood(int n) {
  var ns = n.toString();
  int sum = 0;
  for (int i = 0; i < ns.length; i++) {
    sum += factorials[int.parse(ns[i])];
  }
  return n == sum;
}

void main() {
  var sum = 0;
  for (var i = 10; i < 9999999; i++) {
    if (isGood(i)) {
      sum += i;
    }
  }
  print(sum);
}
