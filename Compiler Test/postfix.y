%{
#define YYSTYPE double
#include <stdio.h>
#include <math.h>
int yylex(void);
void yyerror(const char *s);
%}
%token NUM
%%
input :
      | input line
      ;
line  : '\n'
      | exp '\n'   { printf("Result = %g\n", $1); }
      | error '\n' { yyerrok; }
      ;
exp   : NUM          { $$ = $1; }
      | exp exp '+'  { $$ = $1 + $2; }
      | exp exp '-'  { $$ = $1 - $2; }
      | exp exp '*'  { $$ = $1 * $2; }
      | exp exp '/'  { $$ = $1 / $2; }
      | exp exp '^'  { $$ = pow($1, $2); }
      | exp 'n'      { $$ = -$1; }
      ;
%%
void yyerror(const char *s) { printf("Error: %s\n", s); }
int main(void)
{
    yyparse();
    return 0;
}
