#let índice_de_figuras(doc) = {

  set par(first-line-indent: 0pt)
  
  align(center)[
    #text[= ÍNDICE DE FIGURAS]
  ]
  
  outline(
    title: none,
    target: figure.where(kind: image)
  )
  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}