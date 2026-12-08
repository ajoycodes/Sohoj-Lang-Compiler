%{
#include <stdio.h>
int yylex(void);
void yyerror(const char *s);
char *type_name;
%}
%token INT FLOAT CHAR DOUBLE ID
%%
program :
        | program declaration
        ;
declaration
        : type id_list ';' { printf("Valid declaration: %d %s variable(s)\n", $2, type_name); }
        | error ';'        { printf("Invalid declaration\n"); yyerrok; }
        ;
type    : INT    { type_name = "int"; }
        | FLOAT  { type_name = "float"; }
        | CHAR   { type_name = "char"; }
        | DOUBLE { type_name = "double"; }
        ;
id_list : id_list ',' ID { $$ = $1 + 1; }
        | ID             { $$ = 1; }
        ;
%%
void yyerror(const char *s) { }
int main(void)
{
    yyparse();
    return 0;
}
