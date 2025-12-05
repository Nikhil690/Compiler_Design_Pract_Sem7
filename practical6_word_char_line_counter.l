%{
/*
 * Practical 6: Word, Character, and Line Counter
 * This Lex program counts the number of words, characters, blank spaces,
 * and lines in a C file.
 */
#include <stdio.h>
int word_count = 0;
int char_count = 0;
int line_count = 0;
int space_count = 0;
%}

%%
[a-zA-Z0-9_]+   {
    word_count++;
    char_count += yyleng;
}

" "     {
    space_count++;
    char_count++;
}

"\t"    {
    space_count++;
    char_count++;
}

"\n"    {
    line_count++;
    char_count++;
}

.       {
    char_count++;
}

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter text (Press Ctrl+D to end):\n");
    yylex();
    printf("\n=== Statistics ===\n");
    printf("Number of lines: %d\n", line_count);
    printf("Number of words: %d\n", word_count);
    printf("Number of characters: %d\n", char_count);
    printf("Number of blank spaces: %d\n", space_count);
    return 0;
}
