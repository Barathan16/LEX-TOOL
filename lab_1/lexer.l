%option noyywrap
%{
#include <stdio.h>
%}

%%

"int"|"float"|"char"      { printf("KEYWORD: %s\n", yytext); }
[0-9]+                    { printf("NUMBER: %s\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]*    { printf("IDENTIFIER: %s\n", yytext); }
"="|"+"|"-"|"*"|"/"       { printf("OPERATOR: %s\n", yytext); }
";"                       { printf("SEMICOLON\n"); }
[ \t\n]+                  ;
.                         { printf("UNKNOWN: %s\n", yytext); }

%%

int main() {

    /* Redirect output to file */
    freopen("lex_output", "w", stdout);

    yylex();

    fclose(stdout);
    return 0;
}