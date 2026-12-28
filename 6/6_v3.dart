// Podejście matematyczne

void main() {
  const n = 100;
  const sumOfNumbers = n * (n + 1) ~/ 2;
  const sumOfSquares = n * (n + 1) * (2 * n + 1) ~/ 6;
  const difference = sumOfNumbers * sumOfNumbers - sumOfSquares;

  print(difference); // Wynik: 25164150
}
