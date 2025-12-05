%{
/*
 * Practical 9: Expression Validator - Lexer
 * This is the Lex file for validating expressions with +, -, *, / operators
 */
#include "validator.tab.h"
%}

%%
[0-9]+          { return NUMBER; }
[+]             { return PLUS; }
[-]             { return MINUS; }
[*]             { return MULTIPLY; }
[/]             { return DIVIDE; }
[(]             { return LPAREN; }
[)]             { return RPAREN; }
[ \t]           { /* Ignore whitespace */ }
\n              { return NEWLINE; }
.               { return yytext[0]; }
%%

int yywrap() {
    return 1;
}
