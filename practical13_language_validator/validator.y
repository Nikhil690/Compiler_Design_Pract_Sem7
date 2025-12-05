%{
/*
 * Practical 13: Language Validator (a^n b) - Parser
 * This YACC program recognizes the language (a^n b, n >= 10)
 * Valid strings: at least 10 'a's followed by exactly one 'b'
 */
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
int count = 0;
%}

%token A B NEWLINE INVALID

%%

program:
    | program line
    ;

line:
    string NEWLINE          {
        if (count >= 10) {
            printf("Valid string! (Found %d a's followed by b)\n", count);
        } else {
            printf("Invalid string! (Found only %d a's, need at least 10)\n", count);
        }
        count = 0;
    }
    | NEWLINE               { count = 0; /* Empty line */ }
    | error NEWLINE         { printf("Invalid string!\n"); count = 0; yyerrok; }
    ;

string:
    a_sequence B            { /* At least one a followed by b */ }
    ;

a_sequence:
    A                       { count = 1; }
    | a_sequence A          { count++; }
    ;

%%

void yyerror(const char *s) {
    /* Suppress default error messages */
}

int main() {
    printf("Language Validator for (a^n b, n >= 10)\n");
    printf("Enter strings to validate (or Ctrl+D to exit):\n");
    printf("Valid: at least 10 'a's followed by exactly one 'b'\n");
    printf("Example: aaaaaaaaaab (10 a's + 1 b)\n");
    yyparse();
    return 0;
}
