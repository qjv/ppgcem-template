#let plano_de_trabalho(doc) = {
  
  text[= Plano de trabalho]

  include("../texto/17_plano_de_trabalho.typ")
  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}