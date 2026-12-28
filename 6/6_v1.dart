void main() {
  var sumOfSquares = 0;
  for (var i = 1; i <= 100; i++) {
    sumOfSquares += i * i;
  }
  var sumOfNumbers = 0;
  for (var i = 1; i <= 100; i++) {
    sumOfNumbers += i;
  }
  var difference = (sumOfNumbers * sumOfNumbers - sumOfSquares);
  print(difference);
}
