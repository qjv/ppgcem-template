#let publicações(doc) = {
  
  align(center)[
    #text[= PUBLICAÇÕES]
  ]
  
  set par(first-line-indent: 0cm)
  
  include("../texto/07_publicações.typ")

  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}