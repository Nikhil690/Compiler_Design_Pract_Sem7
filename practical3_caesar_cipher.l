%{
/*
 * Practical 3: Caesar Cipher
 * This Lex program implements the Caesar cipher with a shift of 3.
 * It replaces every letter with the one three letters after it in alphabetical order.
 */
#include <stdio.h>
%}

%%
[a-w]   { printf("%c", yytext[0] + 3); }
[x-z]   { printf("%c", yytext[0] - 23); }
[A-W]   { printf("%c", yytext[0] + 3); }
[X-Z]   { printf("%c", yytext[0] - 23); }
.       { printf("%c", yytext[0]); }
\n      { printf("\n"); }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter text to encode with Caesar cipher (shift=3):\n");
    printf("Press Ctrl+D to end.\n");
    yylex();
    return 0;
}
