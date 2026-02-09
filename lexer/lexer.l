%option noyywrap

%{
#include <stdio.h>
%}

%%
"if"        { printf("PALABRA_CLAVE: if\n"); }
"else"      { printf("PALABRA_CLAVE: else\n"); }
"while"     { printf("PALABRA_CLAVE: while\n"); }

[0-9]+      { printf("NUMERO: %s\n", yytext); }
[a-zA-Z][a-zA-Z0-9]* { printf("IDENTIFICADOR: %s\n", yytext); }

"+"|"-"|"*"|"/"|"=" { printf("OPERADOR: %s\n", yytext); }
";"|"("|")"         { printf("SIMBOLO: %s\n", yytext); }

[ \t\n]+   { }

.          { printf("ERROR LEXICO: %s\n", yytext); }
%%

int main() {
    yylex();
    return 0;
}
