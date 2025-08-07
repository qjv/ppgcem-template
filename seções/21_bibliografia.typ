#let bibliografia(doc) = {
  
  text[= Referência Bibliográficas]
  
  // para não-numerado usar style: "associacao-brasileira-de-normas-tecnicas"
  // para numerado usar style: "institute-of-electrical-and-electronics-engineers"
  bibliography("../bibliografia.bib",
    title: none,
    style: "institute-of-electrical-and-electronics-engineers"
  )
  
}