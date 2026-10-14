// ============================================================
// MÓDULO BASE ABNT — configurações e estilos compartilhados
// ============================================================

// ---- Constantes (ajuste aqui se necessário) ------------------
#let fonte-principal = "Liberation Sans"
#let tamanho-corpo   = 12pt
#let tamanho-nota    = 10pt
#let leading-1-5     = 1.5em
#let leading-simples = 1em
#let recuo-paragrafo = 1.25cm

// ---- Configuração global (texto, página, parágrafo, títulos) ----
#let configurar(numeracao: "1", pagina-inicial: none, corpo) = {
  // Fonte e idioma
  set text(
    font: fonte-principal,
    size: tamanho-corpo,
    lang: "pt",
    region: "BR",
    hyphenate: false,
  )

  // Página A4 margens ABNT
  set page(
    paper: "a4",
    margin: (top: 3cm, left: 3cm, bottom: 2cm, right: 2cm),
    numbering: numeracao,
    number-align: top + right,
  )

  // Parágrafo: entrelinha 1,5; recuo; justificado
  set par(
    leading: leading-1-5,
    justify: true,
    first-line-indent: (amount: recuo-paragrafo, all: true),
  )

  // Reinício de contagem de página (se necessário)
  if pagina-inicial != none {
    counter(page).update(pagina-inicial)
  }

  // Numeração progressiva
  set heading(numbering: "1.1")

  // Estilo dos títulos — tamanho SEMPRE 12pt
  show heading: it => {
    let numero = if it.numbering != none {
      counter(heading).display(it.numbering) + h(0.5em)
    } else { none }

    let conteudo = if it.level == 1 {
      text(weight: "bold", size: tamanho-corpo)[#numero#upper(it.body)]
    } else if it.level == 2 {
      text(weight: "bold", size: tamanho-corpo)[#numero#it.body]
    } else {
      text(weight: "regular", style: "italic", size: tamanho-corpo)[#numero#it.body]
    }

    v(1em)
    block(width: 100%)[
      #set par(first-line-indent: (amount: 0pt, all: true))
      #conteudo
    ]
    v(1em)
  }

  corpo
}

// ---- Notas de rodapé (10pt, espaçamento simples) -------------
#let configurar-rodape(corpo) = {
  show footnote.entry: set text(size: tamanho-nota)
  show footnote.entry: set par(
    leading: leading-simples,
    first-line-indent: (amount: 0pt, all: true),
    justify: true,
  )
  corpo
}

// ---- Citação direta longa (mais de 3 linhas) ------------------
#let citacao-longa(corpo) = {
  v(1em)
  block(inset: (left: 4cm))[
    #set par(first-line-indent: 0pt, leading: leading-simples, justify: true)
    #text(size: tamanho-nota)[#corpo]
  ]
  v(1em)
}

// ---- Seção de referências (título centralizado, esp. duplo) ---
#let referencias(conteudo) = {
  pagebreak()
  align(center)[#text(weight: "bold")[REFERÊNCIAS]]
  v(1.5em)

  // Configuração base: alinhamento à esquerda, espaço simples
  set par(
    first-line-indent: 0pt,
    justify: false,
    leading: leading-simples,   // 1em
  )

  // Força uma linha em branco após cada parágrafo (exceto o último)
  show: it => {
    it
    v(1em)   // blank line de 12pt (equivalente a uma linha simples)
  }

  conteudo
}

// ---- Alíneas no formato a), b), c) ... ------------------------
#let configurar-alineas(corpo) = {
  set enum(numbering: "a)", indent: recuo-paragrafo, body-indent: 0.5cm)
  corpo
}
