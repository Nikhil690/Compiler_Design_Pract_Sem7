%{
/*
 * Practical 1: Count Lines and Characters
 * This Lex program counts the number of lines and characters in the input file.
 */
#include <stdio.h>
int char_count = 0;
int line_count = 0;
%}

%%
\n      { line_count++; char_count++; }
.       { char_count++; }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter text (Press Ctrl+D to end):\n");
    yylex();
    printf("\nNumber of lines: %d\n", line_count);
    printf("Number of characters: %d\n", char_count);
    return 0;
}
