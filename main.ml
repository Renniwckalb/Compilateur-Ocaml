
let _ = 
    try
        let lexbuf = Lexing.from_channel stdin in
        while true do
            let ast = Parseur.main Lexeur.token lexbuf in 
            Format.printf "%a%!" AST.code ast; 
            Format.printf "%a\n%!" AST.print_commande ast
        done
    with
        | Lexeur.Eof -> exit 0 
        | Lexeur.TokenInconu 
        | Parsing.Parse_error -> 
            Printf.printf ("Ceci n'est pas une expression arithmetique\n")