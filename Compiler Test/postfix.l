%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>
#define YYSTYPE double
#include "postfix.tab.h"
%}
number [0-9]+(\.[0-9]+)?
%%
{number}  { yylval = atof(yytext); return NUM; }
[-+*/^n]  { return yytext[0]; }
\n        { return '\n'; }
[ \t]+    ;
.         { printf("Unknown character: %s\n", yytext); }
%%
