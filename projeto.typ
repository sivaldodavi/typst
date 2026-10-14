#import "abnt-base.typ": *

// ---- Funções específicas do projeto (capa, folha de rosto, sumário) ----
#let capa(
  instituicao: "[NOME DA INSTITUIÇÃO]",
  curso: "CURSO DE [NOME DO SEU CURSO]",
  autor: "NOME COMPLETO DO ESTUDANTE",
  titulo: "TÍTULO DO PROJETO:",
  subtitulo: "",
  local: "Pinheiro - MA",
  ano: "2025",
) = page(numbering: none)[
  #align(center)[
    #set par(first-line-indent: (amount: 0pt, all: true), leading: leading-simples)
    #text(weight: "bold")[#instituicao] \
    #text(weight: "bold")[#curso]
    #v(4cm)
    #autor
    #v(1fr)
    #text(weight: "bold")[#titulo] \
    #text(weight: "regular")[#subtitulo]
    #v(1fr)
    #local \
    #ano
  ]
]

#let folha-de-rosto(
  instituicao: "[NOME DA INSTITUIÇÃO]",
  curso: "CURSO DE [NOME DO SEU CURSO]",
  autor: "NOME COMPLETO DO ESTUDANTE",
  titulo: "TÍTULO DO PROJETO:",
  subtitulo: "",
  natureza: "Projeto de pesquisa apresentado à disciplina Metodologia Científica, do curso de Direito da [NOME DA INSTITUIÇÃO], como requisito parcial para obtenção de nota.",
  orientador: "Nome do(a) orientador(a)",
  local: "Pinheiro - MA",
  ano: "2025",
) = page(numbering: none)[
  #align(center)[
    #set par(first-line-indent: (amount: 0pt, all: true), leading: leading-simples)
    #text(weight: "bold")[#instituicao] \
    #text(weight: "bold")[#curso]
    #v(3cm)
    #autor
    #v(4cm)
    #text(weight: "bold")[#titulo] \
    #text(weight: "regular")[#subtitulo]
    #v(2cm)
    #grid(
      columns: (1fr, 8cm),
      [],
      [
        #set align(left)
        #set par(first-line-indent: (amount: 0pt, all: true), leading: leading-simples, justify: true)
        #text(size: 10pt)[
          #natureza
          #v(1em)
          Orientador: #orientador
        ]
      ],
    )
    #v(1fr)
    #local \
    #ano
  ]
]

#let sumario() = page(numbering: none)[
  #align(center)[#text(weight: "bold")[SUMÁRIO]]
  #v(2em)
  #set par(first-line-indent: (amount: 0pt, all: true))
  #outline(title: none, indent: auto)
]

// =============================================================
// INÍCIO DO DOCUMENTO
// =============================================================

// Pré-textuais sem numeração
#show: configurar.with(numeracao: none)

#capa(
  autor: "Nome do(a) estudante",
  titulo: "TÍTULO DO PROJETO EM NEGRITO E MAIÚSCULO:",
  subtitulo: "subtítulo em minúsculo e sem negrito, se houver",
)

#folha-de-rosto(
  autor: "Nome do(a) estudante",
  titulo: "TÍTULO DO PROJETO EM NEGRITO E MAIÚSCULO:",
  subtitulo: "subtítulo em minúsculo e sem negrito, se houver",
  orientador: "Nome do(a) orientador(a)",
)

#sumario()

// Corpo textual: numeração visível, iniciando na página 3
#show: configurar.with(numeracao: "1", pagina-inicial: 3)
#show: configurar-rodape

// =============================================================
// CORPO DO PROJETO
// =============================================================

= PROBLEMA DE PESQUISA

Formulação objetiva da questão que a pesquisa pretende responder. Essa questão
deve ser específica, relevante e passível de investigação científica, servindo como
norteador para toda a pesquisa.

Exemplo: De que forma a aplicação da Lei Geral de Proteção de Dados (LGPD) tem
influenciado as decisões judiciais sobre o uso indevido de informações pessoais
no Brasil?

= HIPÓTESES

- H1. Primeira hipótese do trabalho, alinhada ao problema de pesquisa formulado.

- H2. Segunda hipótese do trabalho, complementar à primeira.

= OBJETIVOS

== Objetivo Geral

Descreva aqui o objetivo geral da pesquisa com verbo no infinitivo, indicando a
finalidade central do estudo.

== Objetivos Específicos

+ Primeiro objetivo específico, detalhando um passo para atingir o objetivo geral.
+ Segundo objetivo específico.
+ Terceiro objetivo específico.

= JUSTIFICATIVA

Explique a relevância do estudo, destacando sua importância acadêmica, científica
e social. Demonstre por que o tema merece ser investigado, aponte lacunas no
conhecimento existente e os impactos que a pesquisa pode gerar.

= REFERENCIAL TEÓRICO

Apresente e discuta as principais teorias, conceitos e estudos já realizados sobre o
tema, utilizando fontes acadêmicas e científicas relevantes. Estabeleça um diálogo
entre diferentes perspectivas dentro do mesmo tema.

= METODOLOGIA

Descreva os métodos e procedimentos que serão utilizados para alcançar os
objetivos do estudo. Inclua o tipo de pesquisa (qualitativa, quantitativa ou mista),
a abordagem (exploratória, descritiva ou explicativa), as técnicas de coleta de dados
e como os dados serão analisados.

= CRONOGRAMA

#v(1em)
#align(center)[
  #set text(size: 10pt)
  #table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: center + horizon,
    stroke: 0.5pt,
    [*ETAPA*],               [*FEV*], [*MAR*], [*ABR*], [*MAI*], [*JUN*],
    [Revisão bibliográfica], [X],     [X],     [],      [],      []      ,
    [Coleta de dados],       [],      [X],     [X],     [],      []      ,
    [Análise dos dados],     [],      [],      [X],     [X],     []      ,
    [Redação do trabalho],   [],      [],      [X],     [X],     [X]     ,
    [Entrega do trabalho],   [],      [],      [],      [],      [X]     ,
  )
]

// =============================================================
// REFERÊNCIAS
// =============================================================
#referencias[
BRASIL. Lei nº 13.709, de 14 de agosto de 2018. *Lei Geral de Proteção de Dados Pessoais (LGPD)*. Brasília, DF: Presidência da República, 2018. Disponível em: https://www.planalto.gov.br. Acesso em: 01 mar. 2025.

HENRIQUES, Antonio; MEDEIROS, João B. *Metodologia Científica da Pesquisa Jurídica*. 9. ed. Rio de Janeiro: Atlas, 2017.
]
