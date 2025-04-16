
let _ =
    if Array.length Sys.argv < 3 then (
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
    )
    else (
        let entree = open_in Sys.argv.(1) in
        let sortie = open_out Sys.argv.(2) in
        let formateur = Format.formatter_of_out_channel sortie in
        try
            let lexbuf = Lexing.from_channel entree in
            while true do
                let ast = Parseur.main Lexeur.token lexbuf in 
                Format.fprintf formateur "%a%!" AST.code ast; 
                Format.fprintf formateur "%a\n\n%!" AST.print_commande ast
            done
        with
            | Lexeur.Eof -> 
                close_in entree;
                close_out sortie;
                exit 0 
            | Lexeur.TokenInconu 
            | Parsing.Parse_error -> 
                close_in entree;
                close_out sortie;
                Printf.printf "Ceci n'est pas une expression arithmetique\n";
    )