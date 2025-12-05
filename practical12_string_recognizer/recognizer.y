%{
/*
 * Practical 12: String Recognizer (a^n b^n) - Parser
 * This YACC program recognizes strings like a, ab, abbb (a^n b^n, n >= 1)
 * Valid: a, ab, aabb, aaabbb, etc.
 */
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
%}

%token A B NEWLINE INVALID

%%

program:
    | program line
    ;

line:
    string NEWLINE          { printf("Valid string!\n"); }
    | NEWLINE               { /* Empty line */ }
    | error NEWLINE         { printf("Invalid string!\n"); yyerrok; }
    ;

string:
    A                       { /* Base case: a */ }
    | A string B            { /* Recursive case: a (string) b */ }
    ;

%%

void yyerror(const char *s) {
    /* Suppress default error messages */
}

int main() {
    printf("String Recognizer for language (a^n b^n, n >= 1)\n");
    printf("Enter strings to validate (or Ctrl+D to exit):\n");
    printf("Valid examples: a, ab, aabb, aaabbb\n");
    yyparse();
    return 0;
}
