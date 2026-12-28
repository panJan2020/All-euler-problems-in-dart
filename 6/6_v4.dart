void main() {
  final numbers = List.generate(100, (i) => i + 1);
  final sum = numbers.reduce((a, b) => a + b);
  final sumOfSquares = numbers.fold(0, (acc, n) => acc + n * n);

  print(sum * sum - sumOfSquares); // Wynik: 25164150
}
