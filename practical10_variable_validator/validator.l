%{
/*
 * Practical 10: Variable Validator - Lexer
 * This is the Lex file for validating variables (lowercase letter followed by digit)
 */
#include "validator.tab.h"
%}

%%
[a-z][0-9]      { return VALID_VAR; }
[a-zA-Z0-9]+    { return INVALID_VAR; }
[ \t]           { /* Ignore whitespace */ }
\n              { return NEWLINE; }
.               { return INVALID_VAR; }
%%

int yywrap() {
    return 1;
}
