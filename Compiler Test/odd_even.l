%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>
#include "odd_even.tab.h"
%}
%%
[0-9]+ {
    yylval = atoi(yytext);
    if (yylval % 2 == 0)
        return EVEN;
    else
        return ODD;
}
\n      { return '\n'; }
[ \t]+  ;
.       { return yytext[0]; }
%%
