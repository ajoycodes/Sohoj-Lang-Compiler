%option noyywrap
%option yylineno
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "sym.tab.h"
%}
ID [a-zA-Z_][a-zA-Z0-9_]*
%%
[ \t\r\n]+   ;
"int"        { return INT; }
"print"      { return PRINT; }
{ID}         { yylval.str = strdup(yytext); return ID; }
[0-9]+       { yylval.num = atoi(yytext); return NUM; }
[-+*/=,;()]  { return yytext[0]; }
.            { printf("Line %d: unknown character '%s'\n", yylineno, yytext); }
%%
