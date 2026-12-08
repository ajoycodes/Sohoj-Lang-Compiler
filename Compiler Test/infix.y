%{
#define YYSTYPE double
#include <stdio.h>
#include <math.h>
int yylex(void);
void yyerror(const char *s);
int err = 0;
%}
%token NUM
%left '+' '-'
%left '*' '/' '%'
%right UMINUS
%right '^'
%%
input :
      | input line
      ;
line  : '\n'
      | exp '\n' {
            if (!err) printf("Result = %g\n", $1);
            err = 0;
        }
      | error '\n' { yyerrok; err = 0; }
      ;
exp   : NUM                { $$ = $1; }
      | exp '+' exp        { $$ = $1 + $3; }
      | exp '-' exp        { $$ = $1 - $3; }
      | exp '*' exp        { $$ = $1 * $3; }
      | exp '/' exp        {
            if ($3 == 0) { printf("Error: divide by zero\n"); err = 1; $$ = 0; }
            else $$ = $1 / $3;
        }
      | exp '%' exp        {
            if ((int)$3 == 0) { printf("Error: modulo by zero\n"); err = 1; $$ = 0; }
            else $$ = (int)$1 % (int)$3;
        }
      | exp '^' exp        { $$ = pow($1, $3); }
      | '-' exp %prec UMINUS { $$ = -$2; }
      | '(' exp ')'        { $$ = $2; }
      ;
%%
void yyerror(const char *s) { printf("Error: %s\n", s); }
int main(void)
{
    yyparse();
    return 0;
}
