%{
/*
 * Practical 10: Variable Validator - Parser
 * This YACC program recognizes valid variables (lowercase letter followed by digit)
 */
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
%}

%token VALID_VAR INVALID_VAR NEWLINE

%%

program:
    | program line
    ;

line:
    VALID_VAR NEWLINE       { printf("Valid variable!\n"); }
    | INVALID_VAR NEWLINE   { printf("Invalid variable!\n"); }
    | NEWLINE               { /* Empty line */ }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main() {
    printf("Enter variables to validate (or Ctrl+D to exit):\n");
    printf("Valid format: lowercase letter followed by a digit (e.g., a1, b5, z9)\n");
    yyparse();
    return 0;
}
