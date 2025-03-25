%token NUMBER PLUS MINUS TIMES DIVISION GPAREN DPAREN EOL PONTO
%left PLUS MINUS
%left TIMES
%nonassoc UMINUS
%type <unit> main commande

%start main
%%
main:
    commande EOL
        {}
;
expression:
    expression PLUS expression
        {}
    | expression MINUS expression
        {}
    | expression TIMES expression
        {}
    | expression DIVISION expression
        {}
    | GPAREN expression DPAREN
        {}
    | MINUS expression %prec UMINUS
        {}
    | NUMBER
        {}
; 
commande:
    expression PONTO
        {}
;
