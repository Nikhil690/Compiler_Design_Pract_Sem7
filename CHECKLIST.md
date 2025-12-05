# Setup Checklist ✓

Use this checklist to ensure your environment is properly set up for all practicals.

## □ Step 1: Install Required Software

```bash
sudo apt update
sudo apt install flex bison gcc make
```

**Verify installation:**
```bash
flex --version    # Should show version 2.x.x
bison --version   # Should show version 3.x.x
gcc --version     # Should show version 9.x.x or higher
```

## □ Step 2: Test Compilation Script

```bash
chmod +x compile.sh
./compile.sh 1
```

Expected output: "✓ Compilation successful!"

## □ Step 3: Test a Simple Lex Program

```bash
echo -e "Hello\nWorld" | ./practical1
```

Expected output:
```
Number of lines: 2
Number of characters: 11
```

## □ Step 4: Test a YACC Program

```bash
./compile.sh 11
cd practical11_calculator
echo "5 + 3" | ./calculator
```

Expected output: "Result: 8"

## □ Step 5: Read Documentation

- [ ] Read README.md for complete setup guide
- [ ] Read QUICKSTART.md for quick examples
- [ ] Read PROJECT_SUMMARY.md for overview

## 📝 Before Starting Each Practical

### For Lex Programs (1-8):
- [ ] Read the comments in the .l file
- [ ] Compile using: `./compile.sh <number>`
- [ ] Test with sample input
- [ ] Try edge cases

### For YACC Programs (9-13):
- [ ] Read the README in the practical directory
- [ ] Understand the grammar rules
- [ ] Compile using: `./compile.sh <number>`
- [ ] Test with valid inputs
- [ ] Test with invalid inputs

## 🎯 Practical Completion Tracker

### Lex Programs
- [ ] Practical 1: Count Lines and Characters
- [ ] Practical 2: Count Vowels and Consonants
- [ ] Practical 3: Caesar Cipher
- [ ] Practical 4: Find Longest Word
- [ ] Practical 5: Lexical Analyzer
- [ ] Practical 6: Word, Character, and Line Counter
- [ ] Practical 7: Pattern Generator
- [ ] Practical 8: Arithmetic Expression Recognizer

### YACC Programs
- [ ] Practical 9: Expression Validator
- [ ] Practical 10: Variable Validator
- [ ] Practical 11: Expression Evaluator (Calculator)
- [ ] Practical 12: String Recognizer (a^n b^n)
- [ ] Practical 13: Language Validator (a^n b, n >= 10)

## 🔍 Troubleshooting Checklist

If compilation fails:
- [ ] Check if flex is installed: `which flex`
- [ ] Check if bison is installed: `which bison`
- [ ] Check if gcc is installed: `which gcc`
- [ ] Try using `-ll` instead of `-lfl`
- [ ] Install libfl-dev: `sudo apt install libfl-dev`

If program doesn't run:
- [ ] Check if executable has execute permission: `ls -l`
- [ ] Make executable: `chmod +x <program>`
- [ ] Check for error messages in compilation output
- [ ] Verify input format matches expected format

## 💾 Test Input Files (Optional)

You can create test input files for each practical:

```bash
# For Practical 1
echo -e "Line 1\nLine 2\nLine 3" > test_input1.txt

# For Practical 2
echo "Hello World" > test_input2.txt

# For Practical 3
echo "abc xyz" > test_input3.txt

# For Practical 5
echo "int main() { return 0; }" > test_input5.txt

# For Practical 11
echo "10 + 5 * 2" > test_input11.txt
```

Then use: `./practical1 < test_input1.txt`

## 📚 Learning Resources

- [ ] Flex Manual: https://westes.github.io/flex/manual/
- [ ] Bison Manual: https://www.gnu.org/software/bison/manual/
- [ ] Lex & YACC Tutorial: http://dinosaur.compilertools.net/

## ✅ Final Verification

Run this command to verify all files are present:

```bash
ls -1 practical*.l | wc -l    # Should show: 8
ls -1d practical*validator practical*calculator practical*recognizer | wc -l  # Should show: 5
```

Total files expected: 28

## 🎓 Ready to Start!

Once all checks are complete, you're ready to begin:

1. Start with Practical 1
2. Work through each practical in order
3. Experiment with the code
4. Modify and test your changes
5. Learn from errors and warnings

**Good luck with your Compiler Design practicals! 🚀**

---

*Last updated: December 5, 2025*
