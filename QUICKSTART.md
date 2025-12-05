# Quick Start Guide

Welcome to the Compiler Design Practicals! This guide will help you get started quickly.

## Setup (First Time Only)

1. **Install required tools:**
   ```bash
   sudo apt update
   sudo apt install flex bison gcc make
   ```

2. **Verify installation:**
   ```bash
   flex --version
   bison --version
   gcc --version
   ```

## Running Practicals

### Method 1: Using the Compilation Script (Easiest)

```bash
# Compile any practical by number
./compile.sh 1    # Compiles practical 1
./compile.sh 9    # Compiles practical 9

# Then run it
./practical1      # For Lex programs (1-8)
cd practical9_expression_validator && ./validator  # For YACC programs (9-13)
```

### Method 2: Manual Compilation

#### For Lex Programs (Practicals 1-8):
```bash
flex practical1_count_lines_chars.l
gcc lex.yy.c -o practical1 -lfl
./practical1
```

#### For YACC Programs (Practicals 9-13):
```bash
cd practical9_expression_validator
bison -d validator.y
flex validator.l
gcc lex.yy.c validator.tab.c -o validator -lfl
./validator
```

## Quick Test Examples

### Practical 1 - Count Lines and Characters
```bash
./compile.sh 1
echo -e "Hello\nWorld" | ./practical1
```

### Practical 3 - Caesar Cipher
```bash
./compile.sh 3
echo "abc xyz" | ./practical3
# Output: def abc
```

### Practical 11 - Calculator
```bash
./compile.sh 11
cd practical11_calculator
echo "5 + 3 * 2" | ./calculator
# Output: Result: 11
```

## Providing Input

You have three options for providing input:

1. **Interactive mode:**
   ```bash
   ./practical1
   # Type your input
   # Press Ctrl+D when done
   ```

2. **From a file:**
   ```bash
   ./practical1 < input.txt
   ```

3. **Using echo/pipe:**
   ```bash
   echo "your input" | ./practical1
   ```

## Practical Overview

| # | Name | Type | Description |
|---|------|------|-------------|
| 1 | Count Lines & Chars | Lex | Counts lines and characters in input |
| 2 | Vowels & Consonants | Lex | Counts vowels and consonants |
| 3 | Caesar Cipher | Lex | Encrypts text with shift of 3 |
| 4 | Longest Word | Lex | Finds the longest word |
| 5 | Lexical Analyzer | Lex | Identifies tokens in code |
| 6 | Word Counter | Lex | Counts words, chars, spaces, lines |
| 7 | Pattern Generator | Lex | Generates decreasing pattern |
| 8 | Expression Recognizer | Lex | Validates arithmetic expressions |
| 9 | Expression Validator | YACC | Validates expression syntax |
| 10 | Variable Validator | YACC | Validates variable format |
| 11 | Calculator | YACC | Evaluates expressions |
| 12 | String Recognizer | YACC | Recognizes a^n b^n pattern |
| 13 | Language Validator | YACC | Validates a^n b (n≥10) |

## Troubleshooting

### Error: "lfl not found"
```bash
# Try using -ll instead
gcc lex.yy.c -o program -ll

# Or install the library
sudo apt install libfl-dev
```

### Error: "yywrap undefined"
Add this to your .l file:
```c
int yywrap() {
    return 1;
}
```

### Error: Compilation warnings
Most warnings can be ignored. If you get errors, check:
- File names are correct
- All required files are present
- Syntax in .l and .y files is correct

## Need Help?

- Check the README.md for detailed setup instructions
- Each YACC practical has its own README in its directory
- Read the comments in the source files for explanations

## Tips

1. Always test with multiple inputs (valid and invalid)
2. Use Ctrl+D to end input when running interactively
3. Check the README in each YACC practical directory for examples
4. Start with simple test cases and gradually increase complexity
5. Read error messages carefully - they often point to the exact issue

Happy coding! 🚀
