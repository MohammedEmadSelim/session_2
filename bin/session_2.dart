import 'dart:io';
import 'dart:math';

/// =================================================
/// GLOBAL DATA
/// =================================================
List<List<dynamic>> users = [];

/// =================================================
/// MAIN FUNCTION
/// =================================================
void main() {

  // =================================================
  // 1️⃣ FUNCTION PARAMETERS
  // =================================================

  // Required positional
  // welcome("Mohammed", "Menofiya", 0);

  // Required named
  // welcome2(name: "Salma", state: "Menofiya");
  // welcome2(name: "Menofiya", state: "Salma", id: 0);

  // =================================================
  // 2️⃣ OPTIONAL NAMED PARAMETERS
  // =================================================
  addUser(name: "Mohammed");
  print(users);

  addUser(name: "Tbarak", address: "Shebin");
  print(users);

  // =================================================
  // 3️⃣ LISTS
  // =================================================
  List<String> names = ["Mohammed", "Alaa", "Ahmed", "Mona"];
  List<int> numbers = [1, 2, 3, 5, 9, 0];
  List<double> scores = [1.2, 3.4, 5.0, 6.0];
  List<dynamic> genericList = ["Rokya", 0, true];

  names.add("Azreel");

  // Loop examples
  // for (int i = 0; i < numbers.length; i++) {
  //   print(numbers[i]);
  // }

  // for (var num in numbers) {
  //   print(num);
  // }

  // List methods
  // print(names.contains("Mohammed"));
  // var result = numbers.where((e) => e < 5).toList();
  // print(result);

  // =================================================
  // 4️⃣ FUNCTIONS & NULL SAFETY
  // =================================================
  sum(num1: 10, num2: 12);
  // sum(); ❌ will cause runtime error because of !

  // Null safety examples
  // int? number = int.tryParse(stdin.readLineSync()!);
  // print(number?.isOdd ?? "Invalid number");

  // =================================================
  // 5️⃣ SWITCH STATEMENT (Example)
  // =================================================
  // degree(75);
}

/// =================================================
/// FUNCTIONS – PARAMETERS
/// =================================================

// Required positional parameters
void welcome(String name, String state, int id) {
  print("Welcome $name from $state, ID: $id");
}

// Required named parameters
void welcome2({required String name, required String state, int? id}) {
  print("Welcome $name from $state, ID: ${id ?? 'N/A'}");
}

/// =================================================
/// OPTIONAL NAMED PARAMETERS
/// =================================================
void addUser({required String name, String? address}) {
  users.add([name, if (address != null) address]);
}

/// =================================================
/// NULL SAFETY & NAMED PARAMETERS
/// =================================================
void sum({int? num1, int? num2}) {
  print(num1! + num2!);
}

/// =================================================
/// SWITCH EXAMPLE
/// =================================================
void degree(double degree) {
  switch (degree) {
    case 0:
      print("Zero");
      break;
    case < 50:
      print("Failure");
      break;
    case < 75:
      print("Accepted");
      break;
    case < 85:
      print("Good");
      break;
    default:
      print("Excellent");
  }
}
