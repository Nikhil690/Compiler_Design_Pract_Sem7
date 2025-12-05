# Compiler Design Practicals

This repository contains practical implementations for Compiler Design course, including Lex and YACC programs.

## Table of Contents
- [Environment Setup](#environment-setup)
- [Installation Instructions](#installation-instructions)
- [Running the Practicals](#running-the-practicals)
- [Practical List](#practical-list)

## Environment Setup

### Prerequisites
- Linux/Unix-based operating system (Ubuntu, Fedora, etc.)
- GCC compiler
- Flex (Fast Lexical Analyzer)
- Bison (YACC-compatible parser generator)

### Installation Instructions

#### For Ubuntu/Debian-based systems:
```bash
sudo apt update
sudo apt install flex bison gcc make
```

#### For Fedora/RHEL-based systems:
```bash
sudo dnf install flex bison gcc make
```

#### For Arch Linux:
```bash
sudo pacman -S flex bison gcc make
```

### Verify Installation
After installation, verify that the tools are installed correctly:

```bash
# Check Flex version
flex --version

# Check Bison version
bison --version

# Check GCC version
gcc --version
```

## Running the Practicals

### For Lex Programs (Practicals 1-8)

1. **Compile the Lex program:**
   ```bash
   flex program.l
   gcc lex.yy.c -o program -lfl
   ```

2. **Run the program:**
   ```bash
   ./program < input.txt
   # OR
   ./program
   # (then type input and press Ctrl+D to end)
   ```

### For YACC Programs (Practicals 9-13)

1. **Compile the YACC program with Lex:**
   ```bash
   bison -d program.y
   flex program.l
   gcc lex.yy.c program.tab.c -o program -lfl
   ```

2. **Run the program:**
   ```bash
   ./program
   # (then type input and press Ctrl+D to end)
   ```

### Alternative Compilation Method

You can also use the traditional `lex` and `yacc` commands if available:

```bash
# For Lex only
lex program.l
gcc lex.yy.c -o program -ll

# For YACC with Lex
yacc -d program.y
lex program.l
gcc lex.yy.c y.tab.c -o program -ll
```

## Practical List

### Lex Programs
1. [Count Lines and Characters](practical1_count_lines_chars.l)
2. [Count Vowels and Consonants](practical2_count_vowels_consonants.l)
3. [Caesar Cipher](practical3_caesar_cipher.l)
4. [Find Longest Word](practical4_longest_word.l)
5. [Lexical Analyzer](practical5_lexical_analyzer.l)
6. [Word, Character, and Line Counter](practical6_word_char_line_counter.l)
7. [Pattern Generator](practical7_pattern_generator.l)
8. [Arithmetic Expression Recognizer](practical8_arithmetic_recognizer.l)

### YACC Programs
9. [Expression Validator](practical9_expression_validator/)
10. [Variable Validator](practical10_variable_validator/)
11. [Expression Evaluator (Calculator)](practical11_calculator/)
12. [String Recognizer (an bn)](practical12_string_recognizer/)
13. [Language Validator (an b)](practical13_language_validator/)

## Common Issues and Solutions

### Issue: `lfl` library not found
**Solution:** Replace `-lfl` with `-ll` in the compilation command, or install the flex library:
```bash
sudo apt install libfl-dev
```

### Issue: `yywrap` undefined reference
**Solution:** Add the following to your Lex file:
```c
int yywrap() {
    return 1;
}
```
Or use the `-lfl` or `-ll` flag during compilation.

### Issue: Conflicts in YACC
**Solution:** Check for ambiguous grammar rules and use precedence declarations:
```yacc
%left '+' '-'
%left '*' '/'
```

## Tips for Running Programs

1. **Create test input files** for each practical to test different scenarios
2. **Use redirection** to provide input from files: `./program < input.txt`
3. **Redirect output** to files if needed: `./program < input.txt > output.txt`
4. **Use echo** for quick testing: `echo "test input" | ./program`

## Directory Structure

```
compiler_design/
├── README.md
├── practicals.md
├── practical1_count_lines_chars.l
├── practical2_count_vowels_consonants.l
├── practical3_caesar_cipher.l
├── practical4_longest_word.l
├── practical5_lexical_analyzer.l
├── practical6_word_char_line_counter.l
├── practical7_pattern_generator.l
├── practical8_arithmetic_recognizer.l
├── practical9_expression_validator/
│   ├── validator.l
│   └── validator.y
├── practical10_variable_validator/
│   ├── validator.l
│   └── validator.y
├── practical11_calculator/
│   ├── calculator.l
│   └── calculator.y
├── practical12_string_recognizer/
│   ├── recognizer.l
│   └── recognizer.y
└── practical13_language_validator/
    ├── validator.l
    └── validator.y
```

## Additional Resources

- [Flex Manual](https://westes.github.io/flex/manual/)
- [Bison Manual](https://www.gnu.org/software/bison/manual/)
- [Lex & YACC Tutorial](http://dinosaur.compilertools.net/)

## License

This repository is for educational purposes.
