%token NUMBER PLUS MINUS TIMES GPAREN DPAREN EOL PONTO
%left PLUS MINUS
%left TIMES
%nonassoc UMINUS
%type <unit> main expression commande

%start main
%%
main:
    expression EOL
        {}  
    | commande EOL
        {}
;
expression:
    expression PLUS expression
        {}
    | expression MINUS expression
        {}
    | expression TIMES expression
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
