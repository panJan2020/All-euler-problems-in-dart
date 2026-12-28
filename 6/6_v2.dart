void main() {
  var sumOfSquares = 0;
  var sumOfNumbers = 0;
  for (var i = 1; i <= 100; i++) {
    sumOfSquares += i * i;
    sumOfNumbers += i;
  }

  final difference = sumOfNumbers * sumOfNumbers - sumOfSquares;
  print(difference);
}
