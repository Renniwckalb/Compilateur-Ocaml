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
    as lexem
    { NUMBER(float_of_string lexem) }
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
