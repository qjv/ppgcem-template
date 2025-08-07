== Figuras

Texto referenciando a @fig-ppgcem e @fig-ppgcem2\.a e @fig-ppgcem2\.b!

#figure(
  image("../imagens/ppgcem.png", width: 30%),
  caption: [Coloque novas figuras dentro da pasta imagens e use este modelo]
) <fig-ppgcem>

#figure(
  grid(
    columns: 2,
    image("../imagens/ppgcem.png", width: 80%) + text("(a) legenda 1"),
    image("../imagens/ppgcem.png", width: 80%) + text("(a) legenda 2"),
  ),
  caption: [Você também pode colocar duas subfiguras usando a função grid, como usado aqui!],
  kind: image,
) <fig-ppgcem2>
== Tabelas

#set table(
  stroke: none,
)

#figure(
  table(columns: 2,
      stroke: none,

      // Configuração das linhas de contorno das células
      table.hline(y: 0, stroke: (dash: "solid", thickness: 1pt),),
      table.hline(y: 1, stroke: (dash: "solid", thickness: 1pt),),
      table.hline(y: 2, stroke: (dash: "solid", thickness: 0.4pt)),
      table.hline(y: 3, stroke: (dash: "solid", thickness: 0.4pt)),
      table.vline(x: 1, stroke: (dash: "solid", thickness: 0.4pt)),

      // Configuração dos valores na tabela
      text(weight: "bold")[Valor 1], text(weight: "bold")[Valor 2],
      "Valor 3", "Valor 4",
      "Valor 5", "Valor 6",
      
    ),
  caption: [Descrição da tabela]
) <tabela-teste>

== Equações

Este texto traz a @eq1.

$ i \u{0127} (partial / (partial t)) Psi(bold(r), t) = [-\u{0127}^2 / (2m) nabla^2 + V(bold(r), t)] Psi(bold(r), t) $<eq1>

== Citação

Basta utilizar `@callister:2007` para citá-lo @callister:2007 (a chave precisa estar presente dentro do bibliografia.bib).