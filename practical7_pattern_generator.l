%{
/*
 * Practical 7: Pattern Generator
 * This Lex program takes a string like "abcd" and prints:
 * abcd
 * abc
 * ab
 * a
 */
#include <stdio.h>
#include <string.h>

void print_pattern(char *str) {
    int len = strlen(str);
    for (int i = len; i > 0; i--) {
        for (int j = 0; j < i; j++) {
            printf("%c", str[j]);
        }
        printf("\n");
    }
}
%}

%%
[a-zA-Z]+   {
    printf("Input string: %s\n", yytext);
    printf("Pattern:\n");
    print_pattern(yytext);
}

[ \t\n]+    { /* Ignore whitespace */ }

.   {
    printf("Invalid input! Please enter only letters.\n");
}

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter a string (e.g., abcd):\n");
    yylex();
    return 0;
}
