%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>
#define YYSTYPE double
#include "infix.tab.h"
%}
digit [0-9]
number {digit}+(\.{digit}+)?
%%
{number}    { yylval = atof(yytext); return NUM; }
[-+*/%^()]  { return yytext[0]; }
\n          { return '\n'; }
[ \t]+      ;
.           { printf("Unknown character: %s\n", yytext); }
%%
