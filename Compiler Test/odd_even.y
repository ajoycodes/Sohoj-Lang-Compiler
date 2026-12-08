%{
#include <stdio.h>
int yylex(void);
void yyerror(const char *s);
%}
%token EVEN ODD
%%
input :
      | input line
      ;
line : '\n'
     | EVEN '\n'  { printf("%d is EVEN\n", $1); }
     | ODD '\n'   { printf("%d is ODD\n", $1); }
     | error '\n' { printf("Invalid input\n"); yyerrok; }
     ;
%%
void yyerror(const char *s) { }
int main(void)
{
    printf("Enter numbers (one per line):\n");
    yyparse();
    return 0;
}
