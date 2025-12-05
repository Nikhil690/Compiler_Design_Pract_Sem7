# Practical 11: Expression Evaluator (Calculator)

This program evaluates arithmetic expressions with addition, subtraction, multiplication, and division.

## Compilation

```bash
bison -d calculator.y
flex calculator.l
gcc lex.yy.c calculator.tab.c -o calculator -lfl
```

## Running

```bash
./calculator
```

## Test Cases

### Valid Expressions:
- `5 + 3` → Result: 8
- `10 - 2 * 3` → Result: 4
- `(4 + 5) * 2` → Result: 18
- `100 / 5 + 3` → Result: 23
- `15 / 3` → Result: 5

### Error Cases:
- `10 / 0` → Division by zero error
