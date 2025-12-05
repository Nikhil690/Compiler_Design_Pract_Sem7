# Practical 9: Expression Validator

This program validates arithmetic expressions with operators: +, -, *, /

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

### Valid Expressions:
- `5 + 3`
- `10 - 2 * 3`
- `(4 + 5) * 2`
- `100 / 5 + 3`

### Invalid Expressions:
- `5 + + 3` (consecutive operators)
- `* 5` (starts with operator)
- `(5 + 3` (unmatched parenthesis)
