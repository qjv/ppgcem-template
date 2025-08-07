Para criar novos anexos:

1. Criar um arquivo novo na pasta `seções` com um nome tipo `41_anexo2.typ`
2. Criar um arquivo novo na pasta `texto` com o mesmo nome do anterior
3. Copiar o texto do `/seções/40_anexo1.typ` para o arquivo novo, ex: `/seções/41_anexo2.typ`
4. Substituir o `anexo1` por `anexo2`
5. Ir no arquivo `main.typ` e importar o `anexo2` assim como o `anexo1` foi importado
6. Ir no final do arquivo `main.typ` e colocar `#anexo1(doc)` na linha abaixo de `#anexo2(doc)`