# Practical 13: Language Validator (a^n b, n >= 10)

This program recognizes the language (a^n b, n >= 10) where n is at least 10.

## Language Description
- Valid strings have at least 10 'a's followed by exactly one 'b'
- Format: aaaaaaaaaa...b (minimum 10 a's + 1 b)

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

### Valid Strings:
- `aaaaaaaaaab` → Valid (exactly 10 a's)
- `aaaaaaaaaaab` → Valid (11 a's)
- `aaaaaaaaaaaaaaaaaaaaab` → Valid (20 a's)

### Invalid Strings:
- `aaaaaaaab` → Invalid (only 9 a's, need 10)
- `ab` → Invalid (only 1 a)
- `aaaaaaaaaabb` → Invalid (2 b's, need exactly 1)
- `b` → Invalid (no a's)
- `baaaaaaaaaa` → Invalid (b comes first)
