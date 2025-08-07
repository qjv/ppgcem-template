#let resultados_e_discussão(doc) = {
  
  text[= Resultados e Discussão]

  include("../texto/18_resultados_e_discussão.typ")
  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}