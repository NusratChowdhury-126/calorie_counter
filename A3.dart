import 'dart:math';

void main() {
  // answer no-1
  void printName() {
    print("1. My name is Nusrat Jahan Chowdhury");
  }
  printName();

  // answer no-2
  void printEvenNumbers(int start, int end) {
    print("2. Even numbers from $start to $end:");
    for (int i = start; i <= end; i++) {
      if (i % 2 == 0) print(i);
    }
  }
  printEvenNumbers(1, 10);

  // answer no-3
  void greet(String name) {
    print("3. Hello, $name");
  }
  greet("John");

  // answer no- 4
  void generatePassword() {
    const characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    Random random = Random();
    String password = "";
    for (int i = 0; i < 8; i++) {
      password += characters[random.nextInt(characters.length)];
    }
    print("4. Random Password: $password");
  }
  generatePassword();

  // 5. Area of a circle
  void areaOfCircle(double radius) {
    double area = 3.1416 * radius * radius;
    print("5. Area of Circle: $area");
  }
  areaOfCircle(5);

  // answer no-6
  void reverseString(String text) {
    String reversed = text.split('').reversed.join();
    print("6. Reversed: $reversed");
  }
  reverseString("hello");

  // answer no-7
  void power(int base, int exponent) {
    int result = 1;
    for (int i = 0; i < exponent; i++) {
      result *= base;
    }
    print("7. $base^$exponent = $result");
  }
  power(5, 3);

  // answer no-8
  void add(int a, int b) {
    print("8. Sum of $a and $b is ${a + b}");
  }
  add(4, 5);

  // answer no-9
  void maxNumber(int a, int b, int c) {
    int max = a;
    if (b > max) max = b;
    if (c > max) max = c;
    print("9. Max number is: $max");
  }
  maxNumber(10, 20, 15);

  // answer no-10
  void isEven(int number) {
    bool result = number % 2 == 0;
    print("10. Is $number even? $result");
  }
  isEven(7);

  // answer no-11
  void createUser(String name, int age, [bool isActive = true]) {
    print("11. Name: $name, Age: $age, Active: $isActive");
  }
  createUser("Nusrat", 20);
  createUser("Urmi", 22, false);

  // answer no-12
  void calculateArea([int length = 1, int width = 1]) {
    int area = length * width;
    print("12. Area: $area");
  }
  calculateArea(4, 5);     // custom
  calculateArea();         // default
}
