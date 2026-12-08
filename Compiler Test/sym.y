%{
#include <stdio.h>
#include <string.h>
int yylex(void);
void yyerror(const char *s);
extern int yylineno;

char *name[100];
int value[100];
int count = 0;

int lookup(char *s)
{
    for (int i = 0; i < count; i++)
        if (strcmp(name[i], s) == 0) return i;
    return -1;
}

void declare(char *s)
{
    if (lookup(s) != -1)
        printf("Line %d: Error: '%s' is already declared\n", yylineno, s);
    else {
        name[count] = s; value[count] = 0; count++;
        printf("Line %d: '%s' declared\n", yylineno, s);
    }
}

int get(char *s)
{
    int i = lookup(s);
    if (i == -1) {
        printf("Line %d: Error: '%s' is not declared\n", yylineno, s);
        return 0;
    }
    return value[i];
}
%}
%union {
    int num;
    char *str;
}
%token INT PRINT
%token <num> NUM
%token <str> ID
%type <num> expr
%left '+' '-'
%left '*' '/'
%%
program :
        | program stmt
        ;
stmt    : INT id_list ';'
        | ID '=' expr ';' {
              int i = lookup($1);
              if (i == -1) printf("Line %d: Error: '%s' is not declared\n", yylineno, $1);
              else { value[i] = $3; printf("%s = %d\n", $1, $3); }
          }
        | PRINT expr ';' { printf("Output: %d\n", $2); }
        | error ';'      { yyerrok; }
        ;
id_list : id_list ',' ID { declare($3); }
        | ID             { declare($1); }
        ;
expr    : NUM            { $$ = $1; }
        | ID             { $$ = get($1); }
        | expr '+' expr  { $$ = $1 + $3; }
        | expr '-' expr  { $$ = $1 - $3; }
        | expr '*' expr  { $$ = $1 * $3; }
        | expr '/' expr  { $$ = $1 / $3; }
        | '(' expr ')'   { $$ = $2; }
        ;
%%
void yyerror(const char *s) { printf("Line %d: %s\n", yylineno, s); }
int main(void)
{
    yyparse();
    return 0;
}
