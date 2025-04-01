%token <float> NUMBER 
%token PLUS MINUS DIVISION TIMES GPAREN DPAREN EOL PONTO
%left PLUS MINUS
%left TIMES DIVISION
%nonassoc UMINUS
%type <float> main expression commande

%start main
%%
main:
    | commande EOL
        { $1 }
;
commande:
    | expression EOL
        { $1 }
    | expression PONTO
        { $1 }

;
expression:
    expression PLUS expression
        { $1 +. $3 }
    | expression MINUS expression
        { $1 -. $3 }
    | expression TIMES expression
        { $1 *. $3 }
    | expression DIVISION expression
        { $1 /. $3 }
    | GPAREN expression DPAREN
        { $2 }
    | MINUS expression %prec UMINUS
        { -. $2 }
    | NUMBER
        { $1 }
; 