%{
/*
 * Practical 13: Language Validator (a^n b) - Lexer
 * This is the Lex file for recognizing language (a^n b, n >= 10)
 */
#include "validator.tab.h"
%}

%%
[a]             { return A; }
[b]             { return B; }
[ \t]           { /* Ignore whitespace */ }
\n              { return NEWLINE; }
.               { return INVALID; }
%%

int yywrap() {
    return 1;
}
