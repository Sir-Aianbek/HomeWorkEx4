// Глобальная переменная для подсчёта общего количества вызовов функций
// Глобальная — значит объявлена вне main() и доступна из любой функции
int totalCalls = 0;

// ══════════════════════════════════════════════
// 1. greet() — функция без параметров и без возвращаемого значения
// void означает, что функция ничего не возвращает
// ══════════════════════════════════════════════
void greet() {
  totalCalls++; // Увеличиваем счётчик при каждом вызове
  print('Hello! Welcome to Dart programming!');
}

// ══════════════════════════════════════════════
// 2. introduce() — функция с позиционными параметрами
// Принимает имя (String) и возраст (int), ничего не возвращает
// ══════════════════════════════════════════════
void introduce(String name, int age) {
  totalCalls++; // Увеличиваем счётчик при каждом вызове
  print('My name is $name and I am $age years old.');
}

// ══════════════════════════════════════════════
// 3. addNumbers() — функция с возвращаемым значением
// Принимает два числа и возвращает их сумму (int)
// ══════════════════════════════════════════════
int addNumbers(int a, int b) {
  totalCalls++; // Увеличиваем счётчик при каждом вызове
  return a + b; // Возвращаем сумму двух чисел
}

// ══════════════════════════════════════════════
// 4. calculateDiscount() — функция с именованными параметрами
// required — параметр обязателен при вызове
// double discount = 0 — необязательный параметр со значением по умолчанию
// double tax = 0       — необязательный параметр со значением по умолчанию
// Формула: finalPrice = price - (price * discount / 100) + (price * tax / 100)
// ══════════════════════════════════════════════
double calculateDiscount({
  required double price,
  double discount = 0,
  double tax = 0,
}) {
  totalCalls++; // Увеличиваем счётчик при каждом вызове
  double finalPrice = price - (price * discount / 100) + (price * tax / 100);
  return finalPrice;
}

// ══════════════════════════════════════════════
// Точка входа в программу
// ══════════════════════════════════════════════
void main() {
  // ── Вызов greet() трижды ──────────────────
  greet(); // totalCalls = 1
  greet(); // totalCalls = 2
  greet(); // totalCalls = 3

  print(''); // Пустая строка для читаемости

  // ── Вызов introduce() трижды с разными данными ──
  introduce('Alex', 25);   // totalCalls = 4
  introduce('Maria', 30);  // totalCalls = 5
  introduce('John', 19);   // totalCalls = 6

  print('');

  // ── Вызов addNumbers(), результат сохраняется в переменную ──
  int result = addNumbers(5, 8); // totalCalls = 7
  print('Sum of 5 and 8 is $result.');

  print('');

  // ── Вызов calculateDiscount() три раза ──────
  // 1) Только с обязательным параметром price
  double price1 = calculateDiscount(price: 100); // totalCalls = 8
  print('Final price: \$$price1');

  // 2) С price и discount (скидка 10%)
  double price2 = calculateDiscount(price: 100, discount: 10); // totalCalls = 9
  print('Final price: \$$price2');

  // 3) С price, discount и tax (скидка 5%, налог 3%)
  double price3 = calculateDiscount(price: 100, discount: 5, tax: 3); // totalCalls = 10
  print('Final price: \$$price3');

  print('');

  // ── Итоговый вывод количества вызовов всех функций ──
  print('Total function calls: $totalCalls');
}
