#import "abnt-base.typ": recuo-paragrafo

#set page(
  paper: "a4",
  margin: (top: 3cm, left: 3cm, bottom: 2cm, right: 2cm),
  numbering: "1",
  number-align: top + right,
  header-ascent: 48%,
)
#set text(font: "Arial", size: 12pt, lang: "pt", region: "BR", hyphenate: false)
#set par(
  leading: 1em,
  spacing: 1em,
  justify: true,
  first-line-indent: (amount: recuo-paragrafo, all: true),
  linebreaks: "simple",
)
#set heading(numbering: none)
#show footnote.entry: set text(size: 10pt)
#show footnote.entry: set footnote.entry(indent: 0pt, gap: 0.5em)
#show footnote.entry: set par(
  leading: 0.4em,
  spacing: 0pt,
  first-line-indent: 0pt,
  justify: true,
)

#let section-heading(title, level: 1, before: 1.5em, after: 1.7em) = {
  let content = if level == 1 {
    text(weight: "bold", upper(title))
  } else if level == 2 {
    text(weight: "bold", title)
  } else {
    emph(title)
  }
  v(before)
  block(width: 100%)[
    #set par(first-line-indent: 0pt, leading: 1em, spacing: 0pt)
    #content
  ]
  v(after)
}

#page(numbering: none)[
  #set par(first-line-indent: 0pt, leading: 1em, spacing: 0pt)
  #align(center)[
    #text(weight: "bold")[FACULDADE SUPREMO REDENTOR - FACSUR]
    \
    CURSO DE DIREITO
  ]
  #v(7.03cm)
  #block(width: 100%)[
    #align(center)[
      #text(weight: "bold")[DIREITO DA PERSONALIDADE]
      \
      Ítalo Gustavo Pinheiro Diniz e Sivaldo Davi Pereira
    ]
  ]
  #linebreak()
  #block(width: 100%)[
    #v(0.2em)
    #align(right)[
      #strong[Disciplina:] Direito Constitucional I
      \
      #strong[Professor(a):] Alana Raissa Martins Pinheiro Furtado
      \
      #strong[Turma:] Noturno, 2º período
      \
      #strong[Data de entrega:] 29/09/2026
    ]
  ]
  #v(1fr)
  #align(center)[
    Pinheiro - MA
    \
    2026
    #v(0.3cm)
  ]
]

#counter(page).update(2)
#set page(numbering: "1", number-align: top + right)

#v(0.2em)
#align(center)[
  #set par(first-line-indent: 0pt, leading: 1em, spacing: 0pt)
  #text(weight: "bold")[DIREITO DA PERSONALIDADE]#footnote[
    Case apresentado à disciplina de Direito Civil I da Faculdade Supremo Redentor – FACSUR
  ]
]
#v(2.75em)
#align(right)[
  #set par(first-line-indent: 0pt, leading: 1em, spacing: 0pt)
  Ítalo Gustavo Pinheiro Diniz#footnote[Discente do 2º período do Curso de Direito - FACSUR.]\
  Sivaldo Davi Pereira#footnote[Discente do 2º período do Curso de Direito - FACSUR.]\
  Alana Raissa Martins Pinheiro Furtado#footnote[Docente da Faculdade Supremo Redentor, especialista.]
]

#section-heading("1 DESCRIÇÃO DO CASO")

Helena, uma influenciadora digital com um grande número de seguidores nas redes sociais, estava produzindo uma série de vídeos sobre uma clínica de estética. Durante uma visita ao local, percebeu um intenso alvoroço e decidiu verificar o que estava acontecendo. Ao chegar, constatou que uma paciente encontrava-se em estado de euforia, manifestando forte insatisfação com o procedimento estético realizado.

Diante da possibilidade de gerar um conteúdo viral, Helena iniciou a gravação, registrando imagens da fachada e do interior da clínica, bem como do médico responsável, Dr. Rafael, e de uma paciente identificada como Marina. Posteriormente, publicou o vídeo acompanhado da seguinte legenda: “Até quando clínicas poderão esconder dos pacientes o que realmente acontece dentro de seus consultórios?”.

O vídeo alcançou aproximadamente 600 mil visualizações, gerando ampla repercussão. Em razão disso, o Dr. Rafael ingressou com ação judicial, alegando ter sofrido prejuízos significativos em decorrência da circulação do vídeo, o qual, segundo ele, induzia o público a acreditar que realizava procedimentos ilegais. Marina também ajuizou ação por danos morais contra Helena, sustentando que fora filmada sem consentimento, o que teria acarretado grave prejuízo à sua reputação.

Diante do ocorrido, quais são os limites da liberdade de expressão quando esta colide com direitos de terceiros, especialmente no que se refere à proteção da honra, da imagem e da reputação?

#pagebreak()
#section-heading("2 IDENTIFICAÇÃO E ANÁLISE DO CASO", before: 0em, after: 0.75em)

#section-heading("2.1. Descrição das decisões possíveis", level: 2, before: 0.75em, after: 1.75em)

O caso apresenta o limite do direito a liberdade de expressão frente ao direito da personalidade. Pelo primeiro, "todo ser humano tem direito à liberdade de opinião e expressão; este direito inclui a liberdade de [...] procurar, receber e transmitir informações e ideias por quaisquer meios[...]" (Declaração Universal dos Direitos Humanos, 1948); pelo segundo "[se tem] o direito da pessoa de defender o que lhe é próprio, ou seja, a sua integridade física [...], a sua integridade intelectual [...] e a sua integridade moral [...]" (Diniz, 2025, p. 218).

Ambos os direitos tem previsão legal: liberdade de expressão esta prevista na Constituição Federal (art. 5º, incisos IV e IX; art. 220), já a personalidade, em especial, no Código Civil (arts. 11 a 21). Além disso, o Marco Civil da Internet, o qual rege as relações entre os internautas, prevê em seu artigo 19 a responsabilidade civil e liberdade no contexto internético (que se aplica ao caso, pois foi feita divulgação pública e informática das imagens).

No caso concreto, a Helena se utiliza da liberdade de expressão mas, conforme alega a defesa do Dr. Rafael e da Marina, não observa que existe direito da personalidade, atingindo-lhes [os ofendidos] a honra, imagem e reputação. Os dois direitos devem ser ponderados, a fim de entender qual deles prevalecerá.

Diante dessa análise, existem duas soluções juridicamente possíveis:

#par(first-line-indent: (amount: recuo-paragrafo, all: true))[a) Os limites da liberdade de expressão findam quando se atinge o direito de terceiros, principalmente a honra e a imagem;]

#par(first-line-indent: (amount: recuo-paragrafo, all: true))[b) Os limites da liberdade de expressão não findam, mesmo que se atinja a honra e a imagem de terceiros, quando há denúncia de interesse público.]

#section-heading("2.2 Descrição dos argumentos", level: 2, before: 1.5em, after: 0.75em)

#section-heading("2.2.1 Os limites da liberdade de expressão findam quando se atinge o direito de terceiros, principalmente a honra e a imagem", level: 3)

#pagebreak()
A liberdade de expressão é, como todos direito fundamental, não absoluto. Assim, quando esbarra em outro, como o da personalidade, pode ser limitada em favor da defesa de outro bem jurídico mais importante; no caso concreto: a imagem e honra.

É garantia da Constituição Federal de 1988 a liberdade de expressão, conforme o artigo 5º, inciso IV: “é livre a manifestação do pensamento, sendo vedado o anonimato” (Brasil, Constituição, 1988). Desse modo, o direito de expressão do cidadão brasileiro possui amparo constitucional sendo lícito o seu pleno exercício. Segundo Bentivegna (2019), a liberdade de expressão abrange, de forma ampla, a livre manifestação do pensamento e da opinião. Este é um dos direitos que integram o rol dos direitos da personalidade previstos no Código Civil de 2002.

A dignidade da pessoa humana, assim como a honra e a privacidade, são outros direitos da personalidade garantidos pelo ordenamento jurídico brasileiro. Segundo Bentivegna, a personalidade pode ser compreendida sob dois diferentes aspectos:

#block(inset: (left: 2.5cm))[
  #set par(leading: 1em, spacing: 0pt, first-line-indent: 0pt, justify: true)
  Para parte da doutrina o termo personalidade não é unívoco, podendo ser considerado sob dois diferentes aspectos: a) um ponto de vista estrutural, porquanto respeite à estrutura das situações jurídicas subjetivas, em que a pessoa “tomada em sua subjetividade, identifica-se como o elemento subjetivo das relações jurídicas”. Nesta acepção, é o atributo da pessoa que a habilita a ser titular de relações jurídicas, ou seja, a ser sujeito de direitos e deveres; b) um outro ponto de vista que concebe a personalidade como o conjunto de características e atributos da pessoa e objeto de proteção por parte do ordenamento jurídico (Bentivegna, 2019, p. 6).
]

Percebe-se, para o autor, a doutrina - embora diferencie as duas visões em aspectos formais e materiais - concorda no sentido de reconhecer que a personalidade possui direito à tutela jurídica.

No caso concreto, a defesa de Helena sustentou que estava exercendo seu direito à liberdade de expressão e que a retirada do vídeo configuraria censura. Contudo, o Código Civil de 2002, em seu artigo 20, dispõe:

#block(inset: (left: 2.5cm))[
  #set par(leading: 1em, spacing: 0pt, first-line-indent: 0pt, justify: true)
  Salvo se autorizadas, ou se necessárias à administração da justiça ou à manutenção da ordem pública, a divulgação de escritos, a transmissão da palavra, ou a publicação, a exposição ou a utilização da imagem de uma pessoa poderão ser proibidas, a seu requerimento e sem prejuízo da indenização que couber, se lhe atingirem a honra, a boa fama ou a respeitabilidade, ou se se destinarem a fins comerciais (Brasil, Código Civil, 2002, art. 20).
]

Na situação em análise, verificou-se, além da violação à honra e à imagem, que o Dr. Rafael comprovou prejuízos materiais, como a perda de contratos profissionais e o cancelamento de consultas, decorrentes da associação de sua imagem a supostas irregularidades. A paciente Mariana, por sua vez, teve sua imagem divulgada sem consentimento, o que expôs aspectos de sua vida privada e gerou constrangimento social e exposição indevida de sua intimidade, em clara violação ao artigo 20 do Código Civil. Assim, conclui-se que a alegação de Helena não encontra respaldo no ordenamento jurídico brasileiro, uma vez que a publicação dos vídeos ocasionou prejuízos ao Dr. Rafael e à paciente Mariana. Dessa forma, a retirada dos vídeos é juridicamente possível, sem que se configure censura. Esses elementos demonstram que a liberdade de expressão, quando exercida de forma abusiva, pode gerar não apenas danos morais, mas também patrimoniais, exigindo limites jurídicos.

Nesse contexto, Souza e Giacomelli (2018) sustentam que a liberdade de expressão encontra limites quando se choca com outros direitos, como a honra e a imagem. O artigo 220, caput e § 1º, da Constituição Federal dispõe que é livre a manifestação do pensamento no Brasil, desde que resguardados os direitos previstos no artigo 5º (Brasil, 1988). Assim, reafirma-se que nenhum direito é absoluto, impondo-se a necessária ponderação entre princípios constitucionais.

Essa compreensão também é acolhida pela jurisprudência do Supremo Tribunal Federal. Na ADPF 130/DF, ao tratar da liberdade de imprensa, o STF afirmou que não há direito fundamental absoluto, devendo-se sempre realizar a ponderação entre princípios constitucionais em conflito. Nesse julgamento, destacou-se que a liberdade de expressão, embora essencial à democracia, não pode servir de escudo para práticas que violem a honra, a imagem ou a dignidade da pessoa humana, impondo-se a responsabilização posterior por eventuais abusos.

Em síntese, a liberdade de expressão possui respaldo constitucional e seu exercício é plenamente válido no ordenamento jurídico brasileiro. Contudo, tanto a legislação quanto a jurisprudência reconhecem que nenhum direito é absoluto, impondo-se a necessária ponderação conforme o artigo 5º da Constituição Federal, que trata dos direitos e garantias fundamentais. Na hipótese examinada, a defesa de Helena sustentou que estava em gozo de seu direito e, por isso, não poderia ser penalizada. Entretanto, o Dr. Rafael e a paciente Mariana são assegurados pela justiça brasileira no sentido de que seus direitos não podem ser violados em razão do exercício abusivo de direitos de terceiros. Dessa forma, prevalece o entendimento de que, diante da colisão de princípios, a honra e a imagem dos requerentes devem ser protegidas, ainda que isso implique restrição proporcional à liberdade de expressão de Helena.

#section-heading("2.2.2 Os limites da liberdade de expressão não findam, mesmo que se atinja a honra e a imagem de terceiros, quando há denúncia de interesse público", level: 3)

A liberdade de expressão é um direito fundamental, previsto constitucionalmente no artigo 5, inciso IV, cujo diz que “é livre a manifestação do pensamento, sendo vedado o anonimato” (Brasil, Constituição, 1988). A honra e a imagem de terceiros, portanto direitos de personalidade, não prevalecem quando se trata assuntos de pessoa notória e de interesse público.

O médico responsável pela clinica é notório no contexto de sua atividade profissional, sendo ele, conforme as lições de Cavalieri Filho, (2026, p. 142) “profissionalmente ligado ao público”, não podendo “reclamar um direito de imagem com a mesma extensão daquele conferido aos particulares não comprometidos com a publicidade”. Ora, não se pode aplicar o direito a imagem ao dr. Rafael, naquele contexto, da mesma forma que se aplicaria a um civil.

Seguindo o mesmo entendimento do doutrinador, a ministra Nancy Andrighi, do STJ, em voto no REsp 1.082.878/RJ, ponderou que a "doutrina e jurisprudência são pacíficas no entendimento de que pessoas públicas e/ou notórias têm seu direito de imagem mais restrito que pessoas que não ostentem tal característica" (Brasil, 2008, p. 6).

Além disso, o fato ocorreu em um local de acesso ao público (o interior da clínica), durante o atendimento, não em um local estritamente privado, mas um ambiente de prestação de serviço de interesse coletivo. Portanto, é à coletividade, e não individualidade, que interessa.

E o interesse coletivo se demonstra, ainda mais, em face da denúncia, que consistiu na divulgação de possíveis irregularidades. A importância se prova, pois, envolve a saúde, o que concorda Bittar (2015, p. 158) ao dizer que “o direito à imagem sofre, como todos os direitos privados, certas limitações decorrentes de exigências da coleti- vidade”.

O atual ministro do STF, Luís Roberto Barroso (2026, p. 227), entende que há “alguns [...] elementos a serem ponderados no conflito entre liberdade de expressão/informação e direitos da personalidade”, citando entre estes a “personalidade pública ou privada da pessoa objeto da notícia” e a “existência de interesse público na divulgação do fato”. Assim, tanto a personalidade, no contexto, é notória e, portanto pública; quanto o assunto é de interesse público demonstrado.

Com isso, a liberdade de expressão não ultrapassou os limites do direito da personalidade, validando-se por se tratar de uma denúncia pública de interesse coletivo e notável relevância.

#section-heading("2.3. Descrição dos critérios e valores", level: 2, after: 1.75em)

A solução do caso deve ser orientada pelos seguintes critérios e valores jurídicos:

#par(first-line-indent: (amount: recuo-paragrafo, all: true))[a) *Direito da personalidade:* é o direito a personalidade própria, que inclui integridade física (ex.: imagem e corpo) e psicológica;]

#par(first-line-indent: (amount: recuo-paragrafo, all: true))[b) *Liberdade de expressão:* direito que possibilita expressa opinião e pensamento livremente.]

#par(first-line-indent: (amount: recuo-paragrafo, all: true))[C) *Ponderação:* aplicação de um princípio/direito em detrimento a outro a depender do caso concreto, sem hierarquizá-los genericamente.]

#v(1.6em)
#align(center)[#text(weight: "bold")[REFERÊNCIAS]]
#v(0.6em)
#set par(leading: 0.43em, spacing: 0pt, first-line-indent: 0pt, justify: false)

BARROSO, Luís R. *Curso de Direito Constitucional Contemporâneo.* 14. ed. Rio \
de Janeiro: SRV, 2026. E-book. ISBN 9786551771620. Disponível em: \
https://integrada.minhabiblioteca.com.br/reader/books/9786551771620/. Acesso em: \
29 set. 2026.

#v(1.6em)
BENTIVEGNA, Carlos Frederico B. *Liberdade de expressão, honra, imagem e \
privacidade: os limites entre o lícito e o ilícito.* Barueri: Manole, 2019. ISBN \
9788520463321. Disponível em:

#pagebreak()

https://integrada.minhabiblioteca.com.br/reader/books/9788520463321/. Acesso em: \
19 set. 2026.

#v(1.6em)
BITTAR, Carlos A. *Os Direitos da Personalidade.* 8. ed. Rio de Janeiro: Saraiva \
Jur, 2015. E-book. ISBN 9788502208292. Disponível em: \
https://integrada.minhabiblioteca.com.br/reader/books/9788502208292/. Acesso em: \
29 set. 2026.

#v(1.6em)
BRASIL. [Constituição (1988)]. *Constituição da República Federativa do Brasil de \
1988.* Brasília, DF: Presidência da República, [2016]. Disponível em: \
https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm. Acesso em: 28 \
set. 2026.

#v(1.6em)
BRASIL. *Lei nº 10.406, de 10 de janeiro de 2002.* Institui o Código Civil. Brasília, \
DF: Presidência da República, [2002]. Disponível em: \
https://www.planalto.gov.br/ccivil_03/leis/2002/l10406compilada.htm. Acesso em: 29 \
set. 2026.

#v(1.6em)
BRASIL. *Lei nº 12.965, de 23 de abril de 2014.* Estabelece princípios, garantias, \
direitos e deveres para o uso da Internet no Brasil. Brasília, DF: Presidência da \
República, 2014. Disponível em: \
https://www.planalto.gov.br/ccivil_03/_ato2011-2014/2014/lei/l12965.htm. Acesso em: \
29 set. 2026.

#v(1.6em)
BRASIL. Superior Tribunal de Justiça. *Recurso Especial nº 1.082.878/RJ.* Brasília, \
DF: Superior Tribunal de Justiça, [2008]. Disponível em: \
https://www.stj.jus.br/websecstj/cgi/revista/REJ.cgi/ATC?seq=4291616&. Acesso em: \
29 set. 2026.

#v(1.6em)
BRASIL. Supremo Tribunal Federal. *Tema 562 da Repercussão Geral.* Brasília, DF: \
Supremo Tribunal Federal, [2020]. Disponível em: \
https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=562. Acesso em: \
29 set. 2026.

#v(1.6em)
BRASIL. Supremo Tribunal Federal (Tribunal Pleno). *Arguição de \
Descumprimento de Preceito Fundamental nº 130/DF.* Requerente: Partido \
Trabalhista Brasileiro – PTB. Interessado: Congresso Nacional e Presidente da \
República. Relator: Min. Carlos Ayres Britto. Julgamento em: 30 abr. 2009. Informa \
Jurídico, [S. l.], 30 abr. 2009. Disponível em: \
https://www.stf.jus.br/arquivo/cms/publicacaoBOInternet/anexo/link_download/casos \
\_relevantes/pt/ADPF_130.pdf. Acesso em: 29 set. 2026.

#v(1.6em)
CAVALIERI FILHO, Sergio. *Programa de Responsabilidade Civil.* 17. ed. Rio de \
Janeiro: Atlas, 2026. E-book. ISBN 9786559778706. Disponível em: \
https://integrada.minhabiblioteca.com.br/reader/books/9786559778706/. Acesso em: \
29 set. 2026.

#v(1.6em)
DINIZ, Maria H. *Dicionário Jurídico Universitário.* 5. ed. Rio de Janeiro: SRV, \
2025. ISBN 9788553623594. Disponível em:

#pagebreak()

https://integrada.minhabiblioteca.com.br/reader/books/9788553623594/. Acesso em: \
29 set. 2026.

#v(1.6em)
ORGANIZAÇÃO DAS NAÇÕES UNIDAS (ONU). *Declaração Universal dos \
Direitos Humanos.* Adotada em 10 de dez. de 1948. Resolução 217 A (III). Paris, \
1948. Disponível em: \
https://www.unicef.org/brazil/declaracao-universal-dos-direitos-humanos. Acesso em: \
19 set. 2026.

#v(1.6em)
SOUSA, Cássio V. S.; GIACOMELLI, Cinthia L. F. *Direito civil I.* Porto Alegre: \
SAGAH, 2018. ISBN 9788595024441. Disponível em: \
https://integrada.minhabiblioteca.com.br/reader/books/9788595024441/. Acesso em: \
19 set. 2026.
