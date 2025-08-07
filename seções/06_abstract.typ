#let abstract(doc) = {
  
  align(center)[
    #text[= ABSTRACT]
    #text(weight: "bold")[#doc.titulo_do_texto_ingles]
  ]
  
  include("../texto/06_abstract.typ")

  text[Keywords: #doc.palavras_chave_ingles.join("; ")]
  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}