# Compilateur OCaml

Petit compilateur d'expressions arithmétiques écrit en OCaml avec `ocamllex` et `ocamlyacc`, réalisé dans le cadre d'un TP de compilation.

Il lit des expressions comme `1+2;`, construit leur arbre de syntaxe abstraite (AST), puis affiche le code correspondant pour une machine à pile, suivi de l'AST.

## Fonctionnement

```text
texte source ──> lexeur.mll ──> parseur.mly ──> AST.ml ──> code pour machine à pile
               (ocamllex)      (ocamlyacc)               + affichage de l'AST
```

Par exemple, `(1+2)*-3.5;` donne :

```text
CsteNb 1.000000
CsteNb 2.000000
AddiNb
CsteNb 3.500000
NegaNb
MultNb
Exp(*( +( Num[1.000000] , Num[2.000000] ) , -' Num[3.500000] ))
```

Le compilateur produit uniquement le texte des instructions : il n'exécute pas le code généré. Pour obtenir le résultat d'un calcul, voir la branche `interpreter`.

## Prérequis

- OCaml, avec `ocamlc`, `ocamllex` et `ocamlyacc`
- `make`

Sous Debian ou Ubuntu : `sudo apt install ocaml make`

## Installation

```sh
git clone https://github.com/Renniwckalb/Compilateur-Ocaml.git
cd Compilateur-Ocaml
```

## Compilation

```sh
make         # produit l'exécutable main
make clean   # supprime les fichiers générés
```

`ocamlyacc` signale 8 conflits shift/reduce. Ils viennent de la priorité de la division (voir [Limites connues](#limites-connues)) et n'empêchent pas la compilation.

## Utilisation

Chaque expression se termine par un `;` suivi d'un retour à la ligne.

**Sur l'entrée standard :**

```sh
$ echo "1+2;" | ./main
CsteNb 1.000000
CsteNb 2.000000
AddiNb
Exp(+( Num[1.000000] , Num[2.000000] ))
```

**Avec un fichier d'entrée et un fichier de sortie :**

```sh
./main test1 resultat
```

Le fichier de sortie est écrasé s'il existe déjà. Le dépôt contient un exemple d'entrée (`test1`) et la sortie obtenue (`test2`).

Une entrée invalide affiche `Ceci n'est pas une expression arithmetique` et arrête le programme.

## Langage reconnu

| Élément | Syntaxe | Instruction générée |
| --- | --- | --- |
| Nombre | `3`, `3.14`, `.5`, `2.` | `CsteNb n` |
| Addition | `a + b` | `AddiNb` |
| Soustraction | `a - b` | `SubiNb` |
| Multiplication | `a * b` | `MultNb` |
| Division | `a / b` | `DivNb` |
| Négation | `-a` | `NegaNb` |
| Parenthèses | `(a)` | aucune |

Tous les nombres sont des flottants. Les opérandes sont empilés avant l'opérateur (notation postfixée).

## Organisation du code

| Fichier | Rôle |
| --- | --- |
| `lexeur.mll` | Analyse lexicale |
| `parseur.mly` | Grammaire et construction de l'AST |
| `AST.ml` | Type de l'AST, affichage et génération de code |
| `main.ml` | Point d'entrée, gestion des entrées et sorties |

## Branches et versions

| Branche | Contenu |
| --- | --- |
| `main` | Version la plus récente du compilateur |
| `parseur` | Analyse syntaxique seule |
| `parseur_work` | Ajout des booléens et des comparaisons, en cours |
| `interpreter` | Interpréteur qui calcule directement le résultat |
| `ast` | Construction et affichage de l'AST |
| `code_gen` | Génération de code |

| Tag | Étape |
| --- | --- |
| `p0.0` | Premier parseur |
| `p0.1` | Division et nombres décimaux |
| `i0.1` | Interpréteur |
| `c0.0` | AST |
| `c0.1` | Génération de code |
| `c0.1.1`, `c0.1.2` | Fichiers d'entrée et de sortie |

## Limites connues

- **Priorité de la division :** `/` n'a pas de priorité déclarée dans `parseur.mly`. `8/2+1` est donc lu comme `8/(2+1)`, `8/2/2` comme `8/(2/2)` et `8*2/2` comme `8*(2/2)`. En attendant une correction, il faut ajouter des parenthèses : `(8/2)+1`.
- **Dernière ligne :** une expression qui n'est pas suivie d'un retour à la ligne est ignorée. C'est le cas de `1+3;` dans `test1`, d'où un seul résultat dans `test2`.

## Auteurs

- Pegase
- Jessy Briet
