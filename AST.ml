type commande_a =
      Expr of expression_a
and expression_a =
    | Plus  of expression_a * expression_a
    | Moins of expression_a * expression_a
    | Mult  of expression_a * expression_a
    | Div  of expression_a * expression_a
    | Neg   of expression_a
    | Num   of float
;;


(* Fonctions d'affichage *)

let rec print_commande form = let open Format in function
    | Expr   e    ->  fprintf form "@[<2>Exp(%a)@]" print_expr e 

and print_expr form = let open Format in function
    | Plus  (g,d) -> print_binaire form "+" g d
    | Moins (g,d) -> print_binaire form "-" g d
    | Mult  (g,d) -> print_binaire form "*" g d
    | Div  (g,d) -> print_binaire form "/" g d
    | Neg    e    -> fprintf form "@[<2>%s@ %a@]" "-'" print_expr e 
    | Num    n    -> fprintf form "@[<2>Num[%f]@]" n

and print_binaire form s g d = Format.fprintf form "@[<2>%s%s@ %a%s@ %a%s@]" s "(" print_expr g " ," print_expr d " )"
;; 


let rec code form = let open Format in function
    | Expr   e    ->  fprintf form "%a" code_expr e 

and code_expr form = let open Format in function
    | Plus  (g,d) -> code_binaire form "AddiNb\n" g d
    | Moins (g,d) -> code_binaire form"SubiNb\n" g d
    | Mult  (g,d) -> code_binaire form "MultNb\n" g d
    | Div  (g,d) -> code_binaire form "DivNb\n" g d
    | Neg    e    -> fprintf form "%aNegaNb\n" code_expr e
    | Num    n    -> fprintf form "CsteNb %f\n" n

and code_binaire form s g d = Format.fprintf form "%a%a%s" code_expr g code_expr d s
;;