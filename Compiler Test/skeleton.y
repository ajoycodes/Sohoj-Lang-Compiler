%{
    #include <stdio.h>
    int yylex(void);
    void yyerror(const char *s);
%}

%token NUMBER INT FLOAT
%left '+' '-'
%left '*' '/'

%%
input:
    | input line
    ;
line:
    '\n'
    | exp '\n' { printf("%d\n", $1); }
    | error '\n' { yyerrok; }
    ;

exp: NUMBER {$$ = $1; }
    | exp '+' exp { $$ = $1 + $3; }
    | exp '-' exp { $$ = $1 - $3; }
    | exp '*' exp { $$ = $1 * $3; }
    | exp '/' exp { $$ = $1 / $3; }
    ;


%%

void yyerror(const char *s) {
    printf("%s\n", s);
}

int main(void) {
    return yyparse();
    return 0;
}

