// --- Import de cada seção ---
#import "configurações/template.typ": template
#import "seções/01_capa.typ": capa
#import "seções/02_curriculum_vitae.typ": vitae
#import "seções/03_folha_de_aprovação.typ": aprovação
#import "seções/04_agradecimentos.typ": agradecimentos
#import "seções/05_resumo.typ": resumo
#import "seções/06_abstract.typ": abstract
#import "seções/07_publicações.typ": publicações
#import "seções/08_índice_de_assuntos.typ": índice_de_assuntos
#import "seções/09_índice_de_tabelas.typ": índice_de_tabelas
#import "seções/10_índice_de_figuras.typ": índice_de_figuras
#import "seções/11_siglas_e_abreviaturas.typ": siglas_e_abreviaturas
#import "seções/12_introdução.typ": introdução
#import "seções/13_objetivos.typ": objetivos
#import "seções/14_justificativa.typ": justificativa
#import "seções/15_revisão_bibliográfica.typ": revisão_bibliográfica
#import "seções/16_materiais_e_métodos.typ": materiais_e_métodos
#import "seções/17_plano_de_trabalho.typ": plano_de_trabalho
#import "seções/18_resultados_e_discussão.typ": resultados_e_discussão
#import "seções/19_conclusões.typ": conclusões
#import "seções/20_sugestões_trabalhos_futuros.typ": sugestões_trabalhos_futuros
#import "seções/21_bibliografia.typ": bibliografia
#import "seções/30_apendice1.typ": apêndice1
#import "seções/40_anexo1.typ": anexo1

#show: template

// --- Definições do Documento ---
#let doc = (
  // Nome do aluno, manter a vírgula caso seja só 1
  autor: "Nome do Autor",
  // Título do Trabalho
  titulo_do_texto: "Título do Trabalho",
  // Título a ser obtido
  titulo: "Mestre",
  // Nome do Orientador e Coorientador
  // Mudar o gênero entre "h" e "m", o script adiciona "a" ao final da palavra Orientador e Coorientador
  orientador: "Dr. Alguém da Vida",
  genero_orientador: "h",
  // Comentar ou remover a linha do Coorientador caso não exista
  coorientador: "Dra. Alguém por Aí",
  genero_coorientador: "m",
  // Agência financiadora e número do processo
  agencia_financiadora: "CAPES",
  numero_do_processo: "2021/ABC123-4",
  // Mudar o ano para algum valor fixo caso não seja neste ano
  ano: datetime.today().year(),
  // Palavras-chave que aparecerão no resumo, separar elas com "," e manter entre aspas
  palavras_chave: ("palavra 1", "palavra 2", "palavra 3"),
  // Título e palavras-chave em inglês
  titulo_do_texto_ingles: "Title of the work in english",
  palavras_chave_ingles: ("keyword 1", "keyword 2", "keyword 3"),
  // Deve-se adicionar verso em branco antes de seção nova? Se sim, colocar true
  verso_branco_antes: false,
)

// --- DOCUMENTO ---

// --- Capa ---
#capa(doc)

// --- Curriculum Vitae ---
#vitae(doc)

// --- Numeração ---
#counter(page).update(1)
#set page(numbering: "i")

// --- Folha de Aprovação ---
#aprovação(doc)

// --- Agradecimentos ---
#agradecimentos(doc)

// Resumo
#resumo(doc)

// Abstract
#abstract(doc)

// Publicações
#publicações(doc)

// Índice de Assuntos
#índice_de_assuntos(doc)

// Índice de Tabelas (opcional)
#índice_de_tabelas(doc)

// Índice de Figuras (opcional)
#índice_de_figuras(doc)

// Lista de Siglas e Abreviaturas
#siglas_e_abreviaturas(doc)

// --- Texto Principal ---
#counter(page).update(1)
#set page(numbering: "1")
#set heading(numbering: "1.1.1.1.1")

// Introdução
#introdução(doc)

// Objetivos (opcional)
#objetivos(doc)

// Justificativa (opcional)
#justificativa(doc)

// Revisão Bibliográfica
#revisão_bibliográfica(doc)

// Materiais e Métodos
#materiais_e_métodos(doc)

// Plano de Trabalho (opcional, útil para qualificação)
#plano_de_trabalho(doc)

// Resultados e Discussão
#resultados_e_discussão(doc)

// Conclusões
#conclusões(doc)

// Sugestões para Trabalhos Futuros
#sugestões_trabalhos_futuros(doc)

// Bibliografia
#bibliografia(doc)

// Apêndices (opcional)
#apêndice1(doc)

// Anexos (opcional)
#anexo1(doc)