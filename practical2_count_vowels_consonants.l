%{
/*
 * Practical 2: Count Vowels and Consonants
 * This Lex program counts the number of vowels and consonants in a given string.
 */
#include <stdio.h>
int vowel_count = 0;
int consonant_count = 0;
%}

%%
[aeiouAEIOU]    { vowel_count++; }
[a-zA-Z]        { consonant_count++; }
.               { /* Ignore other characters */ }
\n              { /* Ignore newlines */ }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter a string (Press Ctrl+D to end):\n");
    yylex();
    printf("\nNumber of vowels: %d\n", vowel_count);
    printf("Number of consonants: %d\n", consonant_count);
    return 0;
}
