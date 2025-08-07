#let capa(doc) = {
  set page(header: none, footer: none)
  set par(first-line-indent: 0pt)

  // --- Primeira Capa ---
  align(center)[
    #text(weight: "bold")[
      UNIVERSIDADE FEDERAL DE SÃO CARLOS \
      CENTRO DE CIÊNCIAS EXATAS E DE TECNOLOGIA \
      PROGRAMA DE PÓS-GRADUAÇÃO EM CIÊNCIA E \
      ENGENHARIA DE MATERIAIS
    ]

    #v(2fr)

    #text(1.2em, tracking: 0.1em, upper(doc.titulo_do_texto))

    #v(3fr)

    #align(right)[
      #doc.autor
    ]

    #v(2fr)

    São Carlos \
    #doc.ano
  ]

  pagebreak()

  // --- Folha em Branco ---
  pagebreak()

  // --- Contra-Capa ---
  align(center)[
    #text(weight: "bold")[
      UNIVERSIDADE FEDERAL DE SÃO CARLOS \
      CENTRO DE CIÊNCIAS EXATAS E DE TECNOLOGIA \
      PROGRAMA DE PÓS-GRADUAÇÃO EM CIÊNCIA E \
      ENGENHARIA DE MATERIAIS
    ]
  ]

  v(2cm)

  align(center)[
    #text(1.2em, tracking: 0.1em, upper(doc.titulo_do_texto))
  ]

  v(2cm)

  align(right)[
    #doc.autor
  ]

  v(2cm)

  align(right)[
    #block(
      width: 8.5cm,
      
    )[
      Dissertação apresentada ao Programa de Pós- Graduação em Ciência e Engenharia de Materiais como requisito parcial à obtenção do título de #upper(doc.titulo) EM CIÊNCIA E ENGENHARIA DE MATERIAIS.
    ]
  ]

  v(2cm)

  [
    Orientador#if "genero_orientador" in doc and doc.genero_orientador == "m" {text[a]}: #doc.orientador \
    #if "coorientador" in doc and doc.coorientador != none and doc.coorientador != "" {text[Coorientador#if "genero_coorientador" in doc and doc.genero_coorientador == "m" {text[a]}: #doc.coorientador \ ]}
    Agência Financiadora: #doc.agencia_financiadora - Processo: #doc.numero_do_processo
  ]

  v(1fr)

  align(center)[
    São Carlos \
    #doc.ano
  ]

  pagebreak()

  // --- Página em Branco ---
  pagebreak()
}
