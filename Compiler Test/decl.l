%option noyywrap
%{
#include <stdio.h>
#include "decl.tab.h"
%}
ID [a-zA-Z_][a-zA-Z0-9_]*
%%
[ \t\r\n]+  ;
"int"       { return INT; }
"float"     { return FLOAT; }
"char"      { return CHAR; }
"double"    { return DOUBLE; }
{ID}        { return ID; }
[,;]        { return yytext[0]; }
.           { return yytext[0]; }
%%
