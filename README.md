# String Calculator

A String Calculator implementation using Dart

## Objective

The goal of this project is to build a calculator that can take a string of numbers with various delimiters and return their sum. TDD (Test Driven development) is used for the development of this project.

---

## Features

- Returns `0` for an empty string
- Accepts two or more numbers separated by commas and returns their sum
- Handles newline (`\n`) as a delimiter along with commas
- Supports custom delimiters specified in the format `//[delimiter]\n[numbers]`
- Throws an error when negative numbers are passed

---

## Usage

```bash
git clone git@github.com:devanshu9750/string_calculator.git
cd string_calculator

dart main.dart