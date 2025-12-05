%{
/*
 * Practical 11: Calculator - Lexer
 * This is the Lex file for a simple calculator
 */
#include "calculator.tab.h"
extern int yylval;
%}

%%
[0-9]+          { yylval = atoi(yytext); return NUMBER; }
[+]             { return PLUS; }
[-]             { return MINUS; }
[*]             { return MULTIPLY; }
[/]             { return DIVIDE; }
[(]             { return LPAREN; }
[)]             { return RPAREN; }
[ \t]           { /* Ignore whitespace */ }
\n              { return NEWLINE; }
.               { printf("Unknown character: %s\n", yytext); }
%%

int yywrap() {
    return 1;
}
