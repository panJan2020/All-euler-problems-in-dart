void main() {
  var (a, b) = (2, 8);
  var sum = 0;
  while (a <= 4_000_000) {
    sum += a;
    (a, b) = (b, 4 * b + a);
  }
  print(sum);
}
