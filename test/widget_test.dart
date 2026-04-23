import 'package:flutter_test/flutter_test.dart';

// Email validation function
String? validateEmail(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) return "Enter valid email";

  final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  if (!emailRegex.hasMatch(trimmed)) return "Enter valid email";
  return null;
}

void main() {

  // Test 1: Empty Email
  test('Empty Email Test', () {
    var result = validateEmail("");
    expect(result, "Enter valid email");
  });

  // Test 2: Invalid Email (no @)
  test('Invalid Email Test', () {
    var result = validateEmail("ashwin.com");
    expect(result, "Enter valid email");
  });

  // Test 3: Wrong Format
  test('Wrong Format Email Test', () {
    var result = validateEmail("ashwin@com");
    expect(result, "Enter valid email");
  });

  // Test 4: Valid Email
  test('Valid Email Test', () {
    var result = validateEmail("ashwin@gmail.com");
    expect(result, null);
  });
}
