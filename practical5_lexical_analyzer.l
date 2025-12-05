%{
/*
 * Practical 5: Lexical Analyzer
 * This Lex program distinguishes keywords, integers, floats, identifiers,
 * operators, and comments in a simple programming language.
 */
#include <stdio.h>
%}

%%
"if"|"else"|"while"|"for"|"int"|"float"|"return"|"void"|"char"    {
    printf("KEYWORD: %s\n", yytext);
}

[a-zA-Z_][a-zA-Z0-9_]*  {
    printf("IDENTIFIER: %s\n", yytext);
}

[0-9]+\.[0-9]+  {
    printf("FLOAT: %s\n", yytext);
}

[0-9]+  {
    printf("INTEGER: %s\n", yytext);
}

"+"|"-"|"*"|"/"|"="|"=="|"!="|"<"|">"|"<="|">="  {
    printf("OPERATOR: %s\n", yytext);
}

"("|")"|"{"|"}"|"["|"]"|";"|","  {
    printf("SPECIAL SYMBOL: %s\n", yytext);
}

"//".*  {
    printf("SINGLE-LINE COMMENT: %s\n", yytext);
}

"/*"([^*]|\*+[^*/])*\*+"/"  {
    printf("MULTI-LINE COMMENT: %s\n", yytext);
}

[ \t\n]+    { /* Ignore whitespace */ }

.   {
    printf("UNKNOWN: %s\n", yytext);
}

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter code (Press Ctrl+D to end):\n");
    yylex();
    return 0;
}
