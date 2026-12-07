%option noyywrap

%{
    #include <stdio.h>
    #include <stdlib.h>
    #include "skeleton.tab.h"

    /* #define YYSTYPE double */
%}


DIGIT [0-9]
ID [a-zA-Z_][a-zA-Z0-9_]*

%%
[ \t]+                ;/* ignore whitespace */
"int"                { return INT; }
"float"              { return FLOAT; }
{DIGIT}+             { yylval = atoi(yytext); return NUMBER; }
[-+*//()\n]          { return yytext[0]; }
.                    { return yytext[0]; } /* return any other character as itself */

%%