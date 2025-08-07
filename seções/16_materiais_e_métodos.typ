#let materiais_e_métodos(doc) = {
  
  text[= Materiais e Métodos]

  include("../texto/16_materiais_e_métodos.typ")
  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}