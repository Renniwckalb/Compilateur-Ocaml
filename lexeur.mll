{
open Parseur
exception Eof
exception TokenInconu
}
rule token = parse
[' ' '\t' '\r']
    { token lexbuf }
| ['\n']
    { EOL }
| ['0'-'9']+ '.' ['0'-'9']+ 
| '.' ['0'-'9']+ 
| ['0'-'9']+ '.' 
| ['0'-'9']+
    as var
    { NUMBER(int_of_string var) }
    
| '+'
    { PLUS }
| '-'
    { MINUS }
| '*'
    { TIMES }
| '/'
    { DIVISION }
| '('
    { GPAREN }
| ')'
    { DPAREN }
| ';'
    { PONTO }
| eof
    { raise Eof }
| _
    { raise TokenInconu }
