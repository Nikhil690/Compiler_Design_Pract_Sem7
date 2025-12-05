%{
/*
 * Practical 11: Calculator - Parser
 * This YACC program evaluates arithmetic expressions (simple calculator)
 */
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
%}

%token NUMBER PLUS MINUS MULTIPLY DIVIDE LPAREN RPAREN NEWLINE

%left PLUS MINUS
%left MULTIPLY DIVIDE

%%

program:
    | program expression NEWLINE    { printf("Result: %d\n", $2); }
    | program NEWLINE               { /* Empty line */ }
    ;

expression:
    NUMBER                              { $$ = $1; }
    | expression PLUS expression        { $$ = $1 + $3; }
    | expression MINUS expression       { $$ = $1 - $3; }
    | expression MULTIPLY expression    { $$ = $1 * $3; }
    | expression DIVIDE expression      {
        if ($3 == 0) {
            yyerror("Division by zero");
            $$ = 0;
        } else {
            $$ = $1 / $3;
        }
    }
    | LPAREN expression RPAREN          { $$ = $2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main() {
    printf("Simple Calculator\n");
    printf("Enter expressions to evaluate (or Ctrl+D to exit):\n");
    printf("Supported operators: +, -, *, /\n");
    yyparse();
    return 0;
}
