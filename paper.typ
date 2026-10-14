#import "abnt-base.typ": *

// Aplica configurações ABNT
#show: configurar.with(numeracao: "1")
#show: configurar-rodape

// ---- Metadados / variáveis ------------------------------------
#let nota-titulo = ""
#let nota-autor = "Acadêmico do curso de Direito da instituição de ensino."
#let nota-orientador = "Professor da instituição de ensino."

// ---- Título do artigo -----------------------------------------
#align(center)[
  #set par(first-line-indent: (amount: 0pt, all: true), leading: leading-simples)
  #text(weight: "bold")[ELABORAÇÃO DE ARTIGO CIENTÍFICO:]\
  orientações gerais para pesquisadores iniciantes#if nota-titulo != "" [ #footnote[#nota-titulo] ]
]

#v(1em)

// ---- Autores --------------------------------------------------
#align(right)[
  #set par(first-line-indent: (amount: 0pt, all: true), leading: leading-simples, justify: false)
  Nome do(a) autor(a)#if nota-autor != "" [ #footnote[#nota-autor] ] \
  Prof.(a) responsável#if nota-orientador != "" [ #footnote[#nota-orientador] ]
]

#v(1.5em)

// ---- Resumo e palavras-chave ----------------------------------
#block[
  #set par(first-line-indent: (amount: 0pt, all: true), leading: leading-simples, spacing: 1em)
  #text(weight: "bold")[Resumo:] O resumo é elemento obrigatório constituído de uma sequência de frases objetivas e não uma enumeração de tópicos, no mesmo idioma do trabalho, não se deve ultrapassar a 250 palavras, sintetizando o tema em questão, objetivo do estudo, problemática, método de pesquisa, a metodologia e a conclusão a que se chegou. Deve ter entre 200 a 250 palavras. Deve-se evitar frases longas e não se recorre a citações ou uso de qualquer tipo de ilustração (gráfico, tabela, fórmulas). Esse resumo deve ficar na primeira página em Fonte Times New Roman ou Arial 12, espaçamento simples (1,0) e justificado. Para as palavras-chave recomendamos um parágrafo único com 3 (três) a 5 (cinco) palavras separadas por ponto-e-vírgula, com a primeira letra de cada palavra em maiúsculo e finalizadas por ponto, conforme exemplo abaixo.\
  #text(weight: "bold")[Palavras-chave:] Palavras. Pesquisa. Tema.
]

#v(0.5em)

// =============================================================
// CORPO DO ARTIGO
// =============================================================

= INTRODUÇÃO

Na introdução, deve-se apresentar o tema do artigo e a problemática em que se insere e desenvolver os objetivos que se pretende atingir. Além disso, nesta parte do trabalho são realizadas descrições dos passos dados e dos procedimentos/recursos que foram utilizados no desenvolvimento de resultantes de pesquisa teórica (bibliográfica ou documental), de pesquisa de natureza empírica e relatos de experiência.

Este documento está escrito de acordo com o modelo indicado para publicação do texto para o artigo, assim, serve de referência, ao mesmo tempo em que comenta os diversos aspectos da formatação. Observe as instruções e formate seu artigo de acordo com este padrão. A redação do artigo deve considerar o público ao qual se destina. A linguagem será gramaticalmente correta, precisa, coesa, coerente e, preferencialmente, em terceira pessoa ou utilizando a impessoalização textual.

A seção de desenvolvimento constitui o núcleo central do texto, onde a ideia inicialmente introduzida é minuciosamente elaborada. Esta parte pode ser subdividida em várias seções ou subseções, conforme necessário, para detalhar e explicar as informações e procedimentos que compõem o estudo ou pesquisa.

É fundamental manter uma lógica coesa ao longo da estrutura do texto, garantindo a coesão e coerência entre suas diferentes partes. O texto completo deve ter de 15 a 20 páginas (com referências). As margens devem ser: superior e esquerda 3,0 cm; inferior e direita 2,0 cm. Todas as páginas do documento devem ser numeradas no canto inferior direito.

O tamanho de página deve ser A4. O tipo de fonte para o texto deve ser escrito em Times New Roman ou Arial, tamanho 12. O Título do Artigo deve estar centralizado, tamanho 12 em negrito, com letras maiúsculas.

O sistema de chamada das referências das citações diretas ou indiretas devem ser no formato autor-data (NBR 10520/2002), sendo as notas de rodapé somente explicativas.

= ORIENTAÇÕES GERAIS SOBRE O REFERENCIAL TEÓRICO

Na seção de desenvolvimento do artigo científico, o autor organiza o núcleo da discussão por meio de tópicos e subtópicos, que funcionam como divisões lógicas do texto, permitindo apresentar, aprofundar e articular as ideias de forma progressiva. Os tópicos correspondem às seções principais dessa parte do trabalho e devem refletir os eixos centrais da análise, enquanto os subtópicos detalham aspectos específicos de cada tema, promovendo um encadeamento mais minucioso da argumentação. Em termos formais, utiliza-se a numeração progressiva para estruturar essa organização, iniciando-se com números inteiros para os tópicos (por exemplo, 1, 2, 3) e acrescentando-se subdivisões decimais para os subtópicos (como 1.1, 1.2, 2.1), podendo avançar conforme a necessidade do texto. Essa hierarquização orienta o leitor sobre a relação entre as partes do trabalho e é fundamental que os subtópicos não sejam fragmentos isolados, mas sim etapas de um raciocínio contínuo, no qual cada seção contribui para o desenvolvimento da discussão e para a apresentação dos resultados, garantindo coerência, progressão temática e aprofundamento analítico ao longo do texto.

== Uso de normativas para fundamentar o trabalho acadêmico

No campo do Direito, a menção às normas jurídicas é fundamental para conferir legitimidade, precisão e rigor científico à pesquisa. Isso porque o Direito se estrutura, em grande medida, a partir de leis, códigos, jurisprudências e princípios normativos que orientam a interpretação e a aplicação das regras jurídicas. Ao referenciar essas normas, o pesquisador demonstra domínio técnico do ordenamento jurídico e fundamenta seus argumentos em bases reconhecidas, evitando opiniões meramente subjetivas. Além disso, a utilização adequada das normas permite situar o problema investigado dentro do contexto legal vigente, contribuindo para análises mais consistentes, críticas e alinhadas com a realidade jurídica.

= CITAÇÃO COM REQUISITO ANTIPLÁGIO

O uso adequado de citações curtas e longas é um requisito essencial na elaboração de trabalhos acadêmicos, especialmente como forma de prevenir diferentes tipos de plágio. Esse requisito não é mera formalidade, mas evidencia ao leitor quais ideias pertencem ao autor do trabalho e quais foram extraídas de outras fontes. Ao utilizar corretamente esses recursos, o estudante evita práticas como o plágio direto, quando se copia literalmente um trecho sem indicação de autoria, e o plágio indireto, quando se parafraseia sem dar crédito à fonte original. Além disso, o uso rigoroso das citações contribui para a transparência, a ética acadêmica e a credibilidade do texto, demonstrando respeito à produção intelectual alheia e compromisso com a integridade científica.

== Citação indireta

As citações indiretas são aquelas em que o autor do trabalho faz apena menção às ideias da fonte consultada, utilizando suas próprias palavras. Elas devem ter a indicação da fonte consultada, mas sem especificar a página (Gil, 2011). Importantes destacar, conforme exemplo apresentado neste parágrafo, que o nome do autor apresenta-se apenas com a primeira letra em maiúsculo.

== Citação direta curta

As citações curtas, geralmente com até três linhas, devem ser incorporadas ao parágrafo, entre aspas, sempre acompanhadas da devida referência ao autor.

As citações curtas (até três linhas) diretas são incluídas no texto destacadas entre “aspas”, precedidas ou sucedidas da indicação de autoria. “Quando for necessário especificar no texto a página da fonte consultada, esta deverá seguir a data, separada por vírgula e precedida de 'p.'" (Gil, 2011, p. 189).

== Citação direta longa

Já as citações longas, com mais de três linhas, devem ser apresentadas em bloco destacado, com recuo, fonte menor e sem aspas, conforme as normas técnicas vigentes. Conforme Gil (2011, p. 189)#footnote[Esta citação direta possui inserção de texto do autor deste documento a fim de servir de exemplo para os estudantes. Na fonte original o autor Gil não faz menção à formatação da citação.]:

#citacao-longa[
As citações curtas devem ser inseridas no texto entre aspas, como nos exemplos citados. Citações mais longas, porém, devem vir, afastadas da margem e com fonte em tamanho menor, justificado, espaçamento simples e recuo de 4cm em relação à margem esquerda.
]

Uma informação muito importante é que nunca se deve inserir uma citação direta longa sem fazer comentário sobre ela. É preciso que o autor do trabalho comente no parágrafo seguinte a ideia apresentada na citação, valorizando o pensamento do autor citado e enriquecendo a discussão.

No caso de citação de normas, dar-se preferência de permanecer a formatação da norma no original, como por exemplo a Lei 9.610/1988, que trata sobre direitos autorais:

#citacao-longa[
Art. 46. Não constitui ofensa aos direitos autorais:\
I - a reprodução:\
a) na imprensa diária ou periódica, de notícia ou de artigo informativo, publicado em diários ou periódicos, com a menção do nome do autor, se assinados, e da publicação de onde foram transcritos;\
b) em diários ou periódicos, de discursos pronunciados em reuniões públicas de qualquer natureza;\
[...]\
II - a reprodução, em um só exemplar de pequenos trechos, para uso privado do copista, desde que feita por este, sem intuito de lucro;\
III - a citação em livros, jornais, revistas ou qualquer outro meio de comunicação, de passagens de qualquer obra, para fins de estudo, crítica ou polêmica, na medida justificada para o fim a atingir, indicando-se o nome do autor e a origem da obra;\
IV - o apanhado de lições em estabelecimentos de ensino por aqueles a quem elas se dirigem, vedada sua publicação, integral ou parcial, sem autorização prévia e expressa de quem as ministrou;\
[...]\
VII - a utilização de obras literárias, artísticas ou científicas para produzir prova judiciária ou administrativa;\
[...] (BRASIL, 1998, p. 01)\
]

Note-se que nesta citação direta, obedeceu-se a sequência de tópicos apresentados na lei original, como parágrafos, incisos e alíneas, sempre iniciando na próxima linha. Ainda nesta citação, o autor usou a reticências e os colchetes “[...]” para indicar a subtração de um trecho do texto original que não é importante para este trabalho.

= CONSIDERAÇÕES FINAIS

Parte em que se apresenta as conclusões correspondentes aos objetivos e hipóteses propostos. Após a análise e discussões dos resultados, são apresentadas as conclusões e as descobertas do texto, evidenciando com clareza e objetividade as deduções extraídas dos resultados obtidos ou apontadas ao longo da discussão do assunto. Neste momento são relacionadas às diversas ideias desenvolvidas ao longo do trabalho, num processo de síntese dos principais resultados, com os comentários do autor e as contribuições trazidas pela pesquisa.

Cabe, ainda, lembrar que a conclusão é um fechamento do trabalho estudado, respondendo às hipóteses enunciadas e aos objetivos do estudo, apresentados na Introdução, onde não se permite que nesta seção sejam incluídos dados novos, que já não tenham sido apresentados anteriormente.

// =============================================================
// REFERÊNCIAS
// =============================================================
#referencias[
ABNT. #text(weight: "bold")[ABNT NBR 6022:] informação e documentação: artigo em publicação periódica técnica e/ou científica: apresentação. 2. ed. Rio de Janeiro: ABNT, 2018.

ABNT. #text(weight: "bold")[ABNT NBR 6023:] informação e documentação: referências: elaboração. 2. ed. Rio de Janeiro: ABNT, 2018.

ABNT. #text(weight: "bold")[ABNT NBR 6024:] informação e documentação: numeração progressiva das seções de um documento: apresentação. 2. ed. Rio de Janeiro: ABNT, 2012.

ABNT. #text(weight: "bold")[ABNT NBR 6028:] informação e documentação: resumo, resenha e recensão: apresentação. 2. ed. Rio de Janeiro: ABNT, 2021.

ABNT. #text(weight: "bold")[ABNT NBR 10520:] informação e documentação: citações em documentos: apresentação. Rio de Janeiro: ABNT, 2023.

ABNT. #text(weight: "bold")[ABNT NBR 14724:] informação e documentação: trabalhos acadêmicos: apresentação. 3. ed. Rio de Janeiro: ABNT, 2011.

BRASIL. #text(weight: "bold")[Lei nº 9.610, de 19 de fevereiro de 1998.] Altera, atualiza e consolida a legislação sobre direitos autorais e dá outras providências. Diário Oficial da União, Brasília, DF, 20 fev. 1998.

GIL, Antônio Carlos. #text(weight: "bold")[Métodos e técnicas da pesquisa social.] 6. ed. São Paulo: Atlas, 2011.
]
