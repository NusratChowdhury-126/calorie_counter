import 'dart:io';
void main() {

//answer no-1

print("Enter a number:");
  int number = int.parse(stdin.readLineSync()!);

  if (number % 2 == 0) {
    print("$number is even");
  } 
  else {
    print("$number is odd");
  }

//answer no -2
print("Enter a character:");
  String? ch = stdin.readLineSync();

  if (ch == 'a' || ch == 'e' || ch == 'i' || ch == 'o' || ch == 'u' ||
      ch == 'A' || ch == 'E' || ch == 'I' || ch == 'O' || ch == 'U') {
    print("Vowel");
  } 
  else {
    print("Consonant");
  }

//answer no-3
  print("Enter a digit:");
  int digit = int.parse(stdin.readLineSync()!);

  if (digit > 0) {
    print("$digit is positive");
  }
   else if (digit < 0) {
    print("$digit is negative");
  } 
  else {
    print("The digit is zero");
  }

  //ansswer no-4
  String name = "Nusrat Jahan Chowdhury";
  for (int m = 0; m < 100; m++) {
    print(name);
  }

//answer no-5
 print("Enter a  number:");
  int n = int.parse(stdin.readLineSync()!);

  int sum = 0;
  for (int p = 1; p <= n; p++) {
    sum += p;
  }

  print("Sum of first $n natural numbers is $sum");

// answer no-6
 int num = 5;
  for (int i = 1; i <= 10; i++) {
    print("$num x $i = ${num * i}");
  }
//answer no-7
  for (int num_1 = 1; num_1 <= 9; num_1++) {
    print("Multiplication table of $num_1:");
    for (int j = 1; j <= 10; j++) {
      print("$num_1 x $j = ${num_1 * j}");
    }
    print("");
}

//answer no-8

  print("Enter first number:");
  double num1 = double.parse(stdin.readLineSync()!);

  print("Enter second number:");
  double num2 = double.parse(stdin.readLineSync()!);

  print("Choose operation (+, -, *, /):");
  String op = stdin.readLineSync()!;

  double result;

  switch (op) {
    case '+':
      result = num1 + num2;
      break;
    case '-':
      result = num1 - num2;
      break;
    case '*':
      result = num1 * num2;
      break;
    case '/':
      if (num2 == 0) {
        print("Division by zero is not allowed");
        return;
      }
      result = num1 / num2;
      break;
    default:
      print("Invalid operation");
      return;
  }

  print("Result: $result");

//asnwer no-9
for (int k = 1; k <= 100; k++) {
    if (k == 41) continue;
    print(k);
  }


}

