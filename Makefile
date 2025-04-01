all :
	ocamllex lexeur.mll
	ocamlyacc parseur.mly
	ocamlc -c AST.ml parseur.mli lexeur.ml parseur.ml main.ml
	ocamlc -o main AST.cmo lexeur.cmo parseur.cmo main.cmo 
clean :
	rm -f *.cmo *.cmi lexeur.ml parseur.ml parseur.mli main
