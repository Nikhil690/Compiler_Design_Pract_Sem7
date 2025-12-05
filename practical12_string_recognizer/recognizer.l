%{
/*
 * Practical 12: String Recognizer (a^n b^n) - Lexer
 * This is the Lex file for recognizing strings like abbb, ab, a
 * Language: (a^n b^n, n >= 1)
 */
#include "recognizer.tab.h"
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
