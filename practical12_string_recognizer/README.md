# Practical 12: String Recognizer (a^n b^n)

This program recognizes strings of the language (a^n b^n, n >= 1).

## Language Description
- Valid strings have equal numbers of 'a's followed by equal numbers of 'b's
- Minimum one 'a' and corresponding 'b'

## Compilation

```bash
bison -d recognizer.y
flex recognizer.l
gcc lex.yy.c recognizer.tab.c -o recognizer -lfl
```

## Running

```bash
./recognizer
```

## Test Cases

### Valid Strings:
- `a` → Valid (n=1, but special base case)
- `ab` → Valid (n=1)
- `aabb` → Valid (n=2)
- `aaabbb` → Valid (n=3)
- `aaaabbbb` → Valid (n=4)

### Invalid Strings:
- `aab` → Invalid (unequal count)
- `abb` → Invalid (unequal count)
- `ba` → Invalid (wrong order)
- `aabbaa` → Invalid (b's not at end)
- `b` → Invalid (no a)
