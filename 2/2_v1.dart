void main() {
  var sum = 0;
  var a = 1;
  var b = 2;
  while (a <= 4000000) {
    if (a % 2 == 0) sum += a;
    var temp = b;
    b = a + b;
    a = temp;
  }

  print(sum);
}
