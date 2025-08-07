Para criar novos apêndices:

1. Criar um arquivo novo na pasta `seções` com um nome tipo `31_apêndice2.typ`
2. Criar um arquivo novo na pasta `texto` com o mesmo nome do anterior
3. Copiar o texto do `/seções/30_apêndice1.typ` para o arquivo novo, ex: `/seções/31_apêndice2.typ`
4. Substituir o `apêndice1` por `apêndice2`
5. Ir no arquivo `main.typ` e importar o `apêndice2` assim como o `apêndice1` foi importado
6. Ir no final do arquivo `main.typ` e colocar `#apêndice2(doc)` na linha abaixo de `#apêndice1(doc)`

*OBS:* As referências aqui são atualizadas automaticamente: @callister:2007