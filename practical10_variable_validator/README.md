# Practical 10: Variable Validator

This program recognizes valid variables that start with a lowercase letter followed by a digit.

## Compilation

```bash
bison -d validator.y
flex validator.l
gcc lex.yy.c validator.tab.c -o validator -lfl
```

## Running

```bash
./validator
```

## Test Cases

### Valid Variables:
- `a1`
- `b5`
- `z9`
- `k0`

### Invalid Variables:
- `A1` (uppercase letter)
- `a12` (more than one digit)
- `ab` (no digit)
- `1a` (starts with digit)
- `abc` (no digit)
