#let resumo(doc) = {
  
  align(center)[
    #text[= RESUMO]
    #text(weight: "bold")[#doc.titulo_do_texto]
  ]

  include("../texto/05_resumo.typ")

  text[Palavras-chave: #doc.palavras_chave.join("; ")]
  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}