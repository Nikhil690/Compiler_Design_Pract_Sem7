%{
/*
 * Practical 8: Arithmetic Expression Recognizer
 * This Lex program recognizes a valid arithmetic expression.
 */
#include <stdio.h>
int valid = 1;
%}

%%
[0-9]+          { printf("NUMBER: %s\n", yytext); }
[+\-*/]         { printf("OPERATOR: %s\n", yytext); }
"("             { printf("LEFT PARENTHESIS\n"); }
")"             { printf("RIGHT PARENTHESIS\n"); }
[ \t]           { /* Ignore whitespace */ }
\n              { return 0; }
.               {
                    printf("Invalid character: %s\n", yytext);
                    valid = 0;
                }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter an arithmetic expression:\n");
    yylex();
    
    if (valid) {
        printf("\nThe expression is VALID (lexically)\n");
    } else {
        printf("\nThe expression is INVALID\n");
    }
    
    return 0;
}
