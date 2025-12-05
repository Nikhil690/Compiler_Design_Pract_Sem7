%{
/*
 * Practical 9: Expression Validator - Parser
 * This YACC program validates expressions with +, -, *, / operators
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
    | program expression NEWLINE    { printf("Valid expression!\n"); }
    ;

expression:
    NUMBER
    | expression PLUS expression
    | expression MINUS expression
    | expression MULTIPLY expression
    | expression DIVIDE expression
    | LPAREN expression RPAREN
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Invalid expression: %s\n", s);
}

int main() {
    printf("Enter an arithmetic expression (or Ctrl+D to exit):\n");
    printf("Valid operators: +, -, *, /\n");
    yyparse();
    return 0;
}
