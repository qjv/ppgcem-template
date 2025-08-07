#let template(doc) = {
  // --- Configurações da Página ---
  set page(
    paper: "a4",
    margin: (top: 35mm, bottom: 25mm, inside: 30mm, outside: 30mm),
    header: context {
      if [#calc.rem(here().page(), 2)] == [0] {
      align(left, counter(page).display())
    } else {
      align(right, counter(page).display());
    }},
    footer: none,
  )
  
  // --- Configurações do Texto ---
  set text(
    font: "Inter",
    size: 12pt,
    lang: "pt",
  )
  
  set par(
    leading: 0.65em,
    justify: true,
    first-line-indent: (amount: 1.25cm,
                        all: true)
    
  )

  //
  show heading: it => context {
  // Espaçamento vertical antes e depois dos títulos
    let spacing = if it.level == 1 {
      (above: 0pt, below: 20pt)
    } else {
      (above: 30pt, below: 20pt)
    }
    
    block(breakable: false, ..spacing)[
    #text(weight: "bold", size: 12pt)[
      #if it.level == 1 {upper(it)} else {it}
    ]
  ]
  
  }
  
  // --- Configuração do Sumário ---
  show outline.entry: it => {
    // Remove negrito das entradas
    text(weight: "regular")[
      #it.prefix()
      #if it.level == 1 {upper(it.body())} else {it.body()}
      // Adiciona os pontinhos
      #box(width: 1fr, repeat[.])
      #it.page() \ 
    ]
  }

  // --- Configuração das Tabelas
  show figure.where(
    kind: table
  ): set figure.caption(position: top)

  // --- Configuração das Figures
  show figure.caption: it => context [
*#it.supplement~#it.counter.display()#it.separator*#it.body
]
  show figure.where(kind: table): set figure(supplement: [Tabela])
  show figure.where(kind: image): set figure(supplement: [Figura])

  // --- Configuração das Equações
  set math.equation(numbering: "(1)", supplement: "Equação")

  
  doc
}