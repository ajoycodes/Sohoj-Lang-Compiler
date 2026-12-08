%{
#include <stdio.h>
int yylex(void);
void yyerror(const char *s);
int cur_type;
int sem_err = 0;
%}
%union {
    char *str;
    int kind;
}
%token INT FLOAT CHAR INUM FNUM CLIT
%token <str> ID
%type <kind> value
%%
program :
        | program declaration
        ;
declaration
        : type var_list ';' {
              if (sem_err) printf("Declaration has semantic error(s)\n");
              else printf("Valid declaration\n");
              sem_err = 0;
          }
        | error ';' { printf("Syntax error in declaration\n"); sem_err = 0; yyerrok; }
        ;
type    : INT   { cur_type = 1; }
        | FLOAT { cur_type = 2; }
        | CHAR  { cur_type = 3; }
        ;
var_list: var_list ',' var
        | var
        ;
var     : ID
        | ID '=' value {
              if (cur_type == 1 && $3 == 2) {
                  printf("Semantic error: float value assigned to int '%s'\n", $1);
                  sem_err = 1;
              }
              if (cur_type != 3 && $3 == 3) {
                  printf("Semantic error: char value assigned to '%s'\n", $1);
                  sem_err = 1;
              }
              if (cur_type == 3 && $3 != 3) {
                  printf("Semantic error: number assigned to char '%s'\n", $1);
                  sem_err = 1;
              }
          }
        ;
value   : INUM { $$ = 1; }
        | FNUM { $$ = 2; }
        | CLIT { $$ = 3; }
        ;
%%
void yyerror(const char *s) { }
int main(void)
{
    yyparse();
    return 0;
}
