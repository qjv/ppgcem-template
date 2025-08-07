#let siglas_e_abreviaturas(doc) = {
  
  align(center)[
    #text[= SIGLAS E ABREVIATURAS]
  ]
  
  set par(first-line-indent: 0cm)
  
  include("../texto/11_siglas_e_abreviaturas.typ")
  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}

#let item(abrev, significado) = {
  table(columns: (1fr, 3fr),
        stroke: none, inset: 0pt,
        text(weight: "bold")[#abrev], significado)
}