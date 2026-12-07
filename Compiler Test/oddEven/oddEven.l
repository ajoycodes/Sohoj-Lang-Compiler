%option noyywrap

%{
    #include <stdio.h>
    #include <stdlib.h>
    #include "oddEven.tab.h"

    /* #define YYSTYPE double */
%}

%%
[ \t]+                ;/* ignore whitespace */
[0-9]+                { yylval = atoi(yytext);
                        if (yylval % 2 == 0) {
                            return EVEN;
                        } else {
                            return ODD;
                        }
                      }

\n                   { return '\n';}
.                    { return yytext[0]; } /* return any other character as itself */

%%