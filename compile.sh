#!/bin/bash

# Compilation Script for Compiler Design Practicals
# This script helps compile and run the practicals easily

show_help() {
    echo "Compiler Design Practicals - Compilation Helper"
    echo ""
    echo "Usage: ./compile.sh <practical_number>"
    echo ""
    echo "Examples:"
    echo "  ./compile.sh 1    - Compile practical 1 (Lex only)"
    echo "  ./compile.sh 9    - Compile practical 9 (YACC with Lex)"
    echo ""
    echo "Practical List:"
    echo "  1-8:  Lex programs"
    echo "  9-13: YACC programs"
    echo ""
}

compile_lex() {
    local file=$1
    local output=$2
    echo "Compiling Lex program: $file"
    flex "$file" || { echo "Flex compilation failed!"; exit 1; }
    gcc lex.yy.c -o "$output" -lfl || { echo "GCC compilation failed!"; exit 1; }
    echo "✓ Compilation successful! Executable: $output"
    echo "Run with: ./$output"
}

compile_yacc() {
    local dir=$1
    local lex_file=$2
    local yacc_file=$3
    local output=$4
    
    echo "Compiling YACC program in: $dir"
    cd "$dir" || { echo "Directory not found!"; exit 1; }
    
    bison -d "$yacc_file" || { echo "Bison compilation failed!"; exit 1; }
    flex "$lex_file" || { echo "Flex compilation failed!"; exit 1; }
    gcc lex.yy.c *.tab.c -o "$output" -lfl || { echo "GCC compilation failed!"; exit 1; }
    
    echo "✓ Compilation successful! Executable: $dir/$output"
    echo "Run with: cd $dir && ./$output"
    cd ..
}

# Check if argument is provided
if [ $# -eq 0 ]; then
    show_help
    exit 1
fi

# Get practical number
PRACTICAL=$1

case $PRACTICAL in
    1)
        compile_lex "practical1_count_lines_chars.l" "practical1"
        ;;
    2)
        compile_lex "practical2_count_vowels_consonants.l" "practical2"
        ;;
    3)
        compile_lex "practical3_caesar_cipher.l" "practical3"
        ;;
    4)
        compile_lex "practical4_longest_word.l" "practical4"
        ;;
    5)
        compile_lex "practical5_lexical_analyzer.l" "practical5"
        ;;
    6)
        compile_lex "practical6_word_char_line_counter.l" "practical6"
        ;;
    7)
        compile_lex "practical7_pattern_generator.l" "practical7"
        ;;
    8)
        compile_lex "practical8_arithmetic_recognizer.l" "practical8"
        ;;
    9)
        compile_yacc "practical9_expression_validator" "validator.l" "validator.y" "validator"
        ;;
    10)
        compile_yacc "practical10_variable_validator" "validator.l" "validator.y" "validator"
        ;;
    11)
        compile_yacc "practical11_calculator" "calculator.l" "calculator.y" "calculator"
        ;;
    12)
        compile_yacc "practical12_string_recognizer" "recognizer.l" "recognizer.y" "recognizer"
        ;;
    13)
        compile_yacc "practical13_language_validator" "validator.l" "validator.y" "validator"
        ;;
    *)
        echo "Invalid practical number: $PRACTICAL"
        echo "Valid range: 1-13"
        show_help
        exit 1
        ;;
esac
