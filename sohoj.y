%{
#include <stdio.h>
#include <string.h>
int yylex(void);
void yyerror(const char *s);
extern int yylineno;
extern FILE *yyin;

double sym[26];
int visited[26];

int done;
double mood_value;
%}

%union {
    int index;
    double value;
    char str[100];
}

%token SCENE TATA DHORI POST JODI NAH GHURO THEKE CHOLBE
%token MOOD IDK KAJ NEO
%token SOMAN OSOMAN KOM BESHI BOROJOR ONTOTO AR BA NA
%token <index> VAR
%token <value> NUMBER
%token <str> ID STRING
%type <value> exp
%type <str> post_value body

%left BA
%left AR
%left SOMAN OSOMAN
%left KOM BESHI BOROJOR ONTOTO
%left '+' '-'
%left '*' '/' '%'
%right NA NEG

%%

program:
        functions SCENE statements TATA
            { printf("PROGRAM FINISHED\n"); }
        ;

functions:
        | functions function
        ;

function:
        KAJ ID '(' params ')' '{' NEO tokens ';' '}'
            { printf("FUNCTION DECLARATION DETECTED\n"); }
        ;

params:
        | VAR
        | params ',' VAR
        ;

tokens:
        item
        | tokens item
        ;

item:
        VAR | NUMBER | ID | '(' | ')'
        | '+' | '-' | '*' | '/' | '%'
        | SOMAN | OSOMAN | KOM | BESHI | BOROJOR | ONTOTO | AR | BA | NA
        ;

statements:
        | statements statement
        ;

statement:
        DHORI VAR ';'
            { if (visited[$2] == 1) printf("LINE %d: ERROR - variable %c is already declared\n", yylineno, $2 + 'a');
              visited[$2] = 1;
              sym[$2] = 0;
              printf("VARIABLE DECLARATION: %c\n", $2 + 'a'); }

        | DHORI VAR '=' exp ';'
            { if (visited[$2] == 1) printf("LINE %d: ERROR - variable %c is already declared\n", yylineno, $2 + 'a');
              visited[$2] = 1;
              sym[$2] = $4;
              printf("VARIABLE DECLARATION: %c = %g\n", $2 + 'a', $4); }

        | VAR '=' exp ';'
            { if (visited[$1] == 0) printf("LINE %d: ERROR - variable %c is not declared\n", yylineno, $1 + 'a');
              else {
                  sym[$1] = $3;
                  printf("ASSIGNMENT: %c = %g\n", $1 + 'a', $3);
              } }

        | POST post_value ';'
            { printf("OUTPUT: %s\n", $2); }

        | jodi_chain

        | jodi_chain NAH body
            { printf("ELSE DETECTED\n");
              if (done == 0) printf("%s\n", $3); }

        | mood_head cases '}'

        | mood_head cases IDK ':' body '}'
            { printf("DEFAULT CASE DETECTED\n");
              if (done == 0) printf("%s\n", $5); }

        | GHURO '(' VAR '=' exp THEKE exp ')' body
            { int i;
              printf("FOR LOOP DETECTED\n");
              visited[$3] = 1;
              for (i = $5; i <= $7; i++) {
                  sym[$3] = i;
                  printf("%s\n", $9);
              } }

        | CHOLBE '(' exp ')' body
            { printf("WHILE LOOP DETECTED\n"); }

        | ID '(' ')' ';'
            { printf("FUNCTION CALL DETECTED\n"); }

        | ID '(' args ')' ';'
            { printf("FUNCTION CALL DETECTED\n"); }
        ;

args:
        exp
        | args ',' exp
        ;

jodi_chain:
        JODI '(' exp ')' body
            { printf("IF DETECTED\n");
              done = 0;
              if ($3 != 0) { printf("%s\n", $5); done = 1; } }

        | jodi_chain NAH JODI '(' exp ')' body
            { printf("ELSE IF DETECTED\n");
              if (done == 0 && $5 != 0) { printf("%s\n", $7); done = 1; } }
        ;

mood_head:
        MOOD '(' exp ')' '{'
            { printf("SWITCH DETECTED\n");
              mood_value = $3;
              done = 0; }
        ;

cases:
        | cases exp ':' body
            { printf("CASE DETECTED\n");
              if (done == 0 && $2 == mood_value) { printf("%s\n", $4); done = 1; } }
        ;

body:
        '{' POST post_value ';' '}'     { strcpy($$, $3); }
        ;

post_value:
        exp                             { sprintf($$, "%g", $1); }
        | STRING                        { strcpy($$, $1); }
        ;

exp:
        NUMBER                          { $$ = $1; }
        | VAR                           { if (visited[$1] == 0) { printf("LINE %d: ERROR - variable %c is not declared\n", yylineno, $1 + 'a'); $$ = 0; }
                                          else $$ = sym[$1]; }
        | '(' exp ')'                   { $$ = $2; }
        | exp '+' exp                   { $$ = $1 + $3; }
        | exp '-' exp                   { $$ = $1 - $3; }
        | exp '*' exp                   { $$ = $1 * $3; }
        | exp '/' exp                   { if ($3 == 0) { printf("LINE %d: ERROR - division by zero\n", yylineno); $$ = 0; }
                                          else $$ = $1 / $3; }
        | exp '%' exp                   { if ((int)$3 == 0) { printf("LINE %d: ERROR - division by zero\n", yylineno); $$ = 0; }
                                          else $$ = (int)$1 % (int)$3; }
        | exp SOMAN exp                 { $$ = $1 == $3; }
        | exp OSOMAN exp                { $$ = $1 != $3; }
        | exp KOM exp                   { $$ = $1 < $3; }
        | exp BESHI exp                 { $$ = $1 > $3; }
        | exp BOROJOR exp               { $$ = $1 <= $3; }
        | exp ONTOTO exp                { $$ = $1 >= $3; }
        | exp AR exp                    { $$ = $1 && $3; }
        | exp BA exp                    { $$ = $1 || $3; }
        | NA exp                        { $$ = !$2; }
        | '-' exp %prec NEG             { $$ = -$2; }
        ;

%%

void yyerror(const char *s)
{
    printf("LINE %d: ERROR - %s\n", yylineno, s);
}

int main()
{
    yyin = fopen("input.txt", "r");
    if (yyin == NULL) {
        printf("Cannot open input.txt\n");
        return 1;
    }

    if (freopen("output.txt", "w", stdout) == NULL) {
        printf("Cannot open output.txt\n");
        fclose(yyin);
        return 1;
    }

    yyparse();

    fclose(yyin);
    fclose(stdout);
    return 0;
}
