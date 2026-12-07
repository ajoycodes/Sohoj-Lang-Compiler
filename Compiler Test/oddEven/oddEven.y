%{
    #include <stdio.h>
    int yylex(void);
    void yyerror(const char *s);
%}

%token EVEN ODD

%%
input:
    | input line
    ;
line:
    '\n'
    | exp '\n' {  }
    | error '\n' { yyerrok; }
    ;

exp: EVEN {$$ = $1; 
            printf("Even number: %d\n", $1); }
    | ODD {$$ = $1; 
           printf("Odd number: %d\n", $1); }
    ;


%%

void yyerror(const char *s) {
    printf("%s\n", s);
}

int main(void) {
    return yyparse();
    return 0;
}

