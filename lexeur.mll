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
    { NUMBER }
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
|"true"
    { BOOLEAN True}
|"false"
    { BOOLEAN False }
| "=="
    { EGAL }
| "<="
    { INFEGAL }
| "!"
    { NON }
| "<"
    { INF }
