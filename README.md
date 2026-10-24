# Trabalhos acadêmicos ABNT com Quarto + Typst

Formato `abnt-typst` (pasta `_extensions/abnt/`), baseado na **NBR 14724** e no
**Manual de Normatização FACSUR (2025)**.

## Para começar um trabalho novo

1. Copie o modelo do tipo desejado:
   - `cp modelo-caso.qmd meu-case.qmd`
   - `cp modelo-artigo.qmd meu-artigo.qmd`
   - `cp modelo-projeto.qmd meu-projeto.qmd`
2. Preencha o YAML (título, autores, dados, local, ano).
3. Escreva o texto em Markdown (`#` = seção primária, `##` = secundária, `###` = terciária).
4. `quarto render meu-case.qmd`

Pronto. O PDF sai formatado.

## Estrutura

    _extensions/abnt/
      typst-template.typ   GERAL: página, fonte, títulos, notas, citação, tabela,
                           figura, capa, sumário, referências por tipo
      typst-show.typ       LIGA o YAML ao formato
      tipos/caso.typ       EXCLUSIVO DE CASE: cabeçalho do texto
      tipos/artigo.typ     EXCLUSIVO DE ARTIGO: cabeçalho + resumo
      tipos/projeto.typ    EXCLUSIVO DE PROJETO: página de identificação + cabeçalho
    modelo-*.qmd           pontos de partida
    caso.qmd, artigo.qmd, projeto.qmd   exemplos preenchidos

## Opções do YAML

| Opção | O que faz | Padrão |
|---|---|---|
| `abnt-capa` | gera capa automática | `true` |
| `abnt-folha-rosto` | gera 2ª página com natureza do trabalho | `false` |
| `abnt-instituicao` | nome da faculdade | — |
| `abnt-curso` | nome do curso | — |
| `abnt-subtitulo` | subtítulo, se houver | — |
| `abnt-autores` | lista de nomes para a capa | — |
| `abnt-dados` | lista de "Disciplina: X", "Professor(a): Y", etc. | — |
| `abnt-local` | cidade | — |
| `abnt-ano` | ano | — |
| `abnt-numeracao` | `"1"` = numera; `"none"` = sem números | `"1"` |
| `abnt-numeracao-secoes` | `"1.1"` (automática) ou `"none"` (números digitados) | `"1.1"` |
| `abnt-sem-quebra-secoes` | `true` = seções primárias não quebram página | `false` |
| `abnt-sumario` | `true` = sumário em página própria | `false` |
| `abnt-fonte` | `"Times New Roman"` (padrão: Arial) | Arial |
| `abnt-pagina-inicial` | reinicia a contagem de páginas | — |

## Numeração

- `abnt-numeracao: "1"` (padrão) → capa sem número, texto a partir de "2".
- `abnt-numeracao: "none"` → sem números em nenhuma página.

## Referências por tipo

No fim do `.qmd`, use um bloco `{=typst}`:

```typst
#abnt-bibliografia((
  ref-livro("Silva, José", "Direito Constitucional Brasileiro", "São Paulo", "Atlas", "2020", edicao: "3. ed."),
  ref-lei("Lei nº 10.406, de 10 de janeiro de 2002. Institui o Código Civil", "Brasília", "Diário Oficial da União", "11 jan. 2002", url: "https://www.planalto.gov.br", acesso: "5 mar. 2024"),
  ref-juris("SUPREMO TRIBUNAL FEDERAL (STF)", "580.252-7/RS", "Min. Gilmar Mendes", "5 mar. 2021", "Diário da Justiça Eletrônico", tipo: "Recurso Extraordinário", url: "https://www.stf.jus.br", acesso: "20 jun. 2023"),
))
```

| Função | Uso | Argumentos principais |
|---|---|---|
| `ref-livro` | livro, manual, e-book | autor, título, local, editora, ano; `edicao:`, `subtitulo:`, `url:`, `acesso:`, `extra:` |
| `ref-capitulo` | capítulo de obra coletiva | autor, título do capítulo, obra, organizador, local, editora, ano; `paginas:` |
| `ref-artigo` | artigo de periódico | autor, título, periódico, local, data; `volume:`, `numero:`, `paginas:` |
| `ref-lei` | Constituição, lei, decreto, MP | titulo, local, publicação, data; `jurisdicao:`, `ementa:`, `formato:` (`"diario"` ou `"livro"`), `url:`, `acesso:` |
| `ref-juris` | STF, STJ, TJ, TRF, TST | tribunal, número, relator, julgado, publicação; `tipo:`, `orgao:`, `url:`, `acesso:` |
| `ref-site` | página, portal, notícia | título, site, ano, url, acesso; `autor:` opcional |
| `ref-doc` | parecer, contrato, documento institucional | título, local, órgão, ano; `autor:`, `url:`, `nota:` |
| `ref-texto` | entrada livre (qualquer caso) | chave de ordenação, texto em conteúdo |

- **Ordem:** `abnt-bibliografia` preserva a ordem digitada. Para ordenar alfabeticamente (NBR 6023), use `abnt-bibliografia((...), ordenar: true)`.
- **Datas de acesso:** `"5 mar. 2024"` (mês com 3 letras + ponto).
- **Negrito:** dentro dos `ref-*`, use `*...*` (sintaxe Typst). Em `ref-texto`, o texto pode ser conteúdo: `[BRASIL. *Código Civil.* Lei...]`.

## Citação longa

Bloco `> ...` no Markdown vira, automaticamente, citação recuada 4 cm em 10 pt, sem aspas.

## Tabela e figura

```typst
#abnt-tabela(
  legenda: [Tabela 1 – Descrição],
  fonte: [Elaborada pelo autor (2026).],
)[
  #table(columns: (1fr, 1fr), [*A*], [*B*], [1], [2])
]

#abnt-figura(
  legenda: [Figura 1 – Descrição],
  fonte: [Dados da pesquisa (2026).],
)[
  #rect(width: 60%, height: 3cm)[#align(center + horizon)[imagem]]
]
```

## Renderizar

    quarto render                # todos os .qmd de _quarto.yml
    quarto render meu-case.qmd   # só um

Requer Quarto 1.9+. Arial precisa estar instalada (ou use `abnt-fonte`).
Sem Arial, o PDF usa Liberation Sans.
