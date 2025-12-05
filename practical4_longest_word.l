%{
/*
 * Practical 4: Find Longest Word
 * This Lex program finds the longest word in the input.
 * A word is defined as a contiguous string of upper and lower case letters.
 */
#include <stdio.h>
#include <string.h>

char longest_word[1000] = "";
int max_length = 0;
%}

%%
[a-zA-Z]+   {
                if (yyleng > max_length) {
                    max_length = yyleng;
                    strcpy(longest_word, yytext);
                }
            }
.           { /* Ignore other characters */ }
\n          { /* Ignore newlines */ }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter text (Press Ctrl+D to end):\n");
    yylex();
    
    if (max_length > 0) {
        printf("\nLongest word: %s\n", longest_word);
        printf("Length: %d\n", max_length);
    } else {
        printf("\nNo words found!\n");
    }
    
    return 0;
}
