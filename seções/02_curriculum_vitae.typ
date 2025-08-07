#let vitae(doc) = {
  set page(header: none, footer: none)
  
  v(1fr)
  
  align(center)[
    #text(weight: "bold")[VITAE DO CANDIDATO]
    
    #v(0.2cm)
    
    #include("../texto/02_curriculum_vitae.typ")
    
  ]
  
  v(1fr)
  
  pagebreak()

  // --- Página em Branco ---
  // Um página em branco é gerada se esta for ímpar para que novas seções comecem sempre do lado direito
  if [calc.rem(here().page(), 2)] != [0] and doc.verso_branco_antes == true {
    pagebreak()}
}