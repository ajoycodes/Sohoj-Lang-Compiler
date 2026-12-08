%option noyywrap
%{
#include <stdio.h>
#include <string.h>
#include "init.tab.h"
%}
ID [a-zA-Z_][a-zA-Z0-9_]*
DIGIT [0-9]
%%
[ \t\r\n]+          ;
"int"               { return INT; }
"float"             { return FLOAT; }
"char"              { return CHAR; }
{ID}                { yylval.str = strdup(yytext); return ID; }
{DIGIT}+"."{DIGIT}+ { return FNUM; }
{DIGIT}+            { return INUM; }
\'.\'               { return CLIT; }
[,;=]               { return yytext[0]; }
.                   { return yytext[0]; }
%%
