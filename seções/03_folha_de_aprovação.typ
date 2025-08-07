// --- Import para Leitura de PDF ---
#import "@preview/muchpdf:0.1.0": muchpdf

#let aprovação(doc) = {

 include("../texto/03_folha_de_aprovação.typ")
 
 muchpdf(read("../documentos/ppgcem.pdf", encoding: none))
 
 pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}