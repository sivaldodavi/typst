#import "abnt-base.typ": *

// ---- Template de case ----------------------------------------
#let template-case(
  tipo: "RELATÓRIO:",
  tema: "TÍTULO DO TRABALHO",
  nota-tema: none,
  discente: "Nome do Aluno",
  nota-discente: none,
  docente: "Nome do Professor",
  nota-docente: none,
  sumario: false,
  corpo
) = {
  // Usa a configuração base da ABNT (já com fonte, margens, parágrafos, headings)
  configurar(numeracao: "1", {
    show: configurar-rodape

    // Cabeçalho do case
    {
      set par(first-line-indent: 0pt, justify: false)
      align(center)[
        #strong[#tipo] #tema #if nota-tema != none { footnote(nota-tema) }
      ]
      v(1em)
      align(right)[
        #set par(leading: leading-1-5)
        #discente #if nota-discente != none { footnote(nota-discente) }\
        #docente #if nota-docente != none { footnote(nota-docente) }
      ]
    }

    v(2em)

    if sumario {
      outline(title: "SUMÁRIO", indent: auto)
      pagebreak()
    }

    corpo
  })
}

// ============================================================
// INÍCIO DO DOCUMENTO
// ============================================================

#show: template-case.with(
  tipo: "RELATÓRIO PARCIAL:",
  tema: "INTELIGÊNCIA ARTIFICIAL E RESPONSABILIDADE CIVIL",
  nota-tema: "Case apresentado à disciplina de Direito Civil IV, do curso de Direito da instituição de ensino.",
  discente: "Nome do(a) estudante",
  nota-discente: "Discente do curso de Direito da instituição de ensino.",
  docente: "Nome do(a) docente",
  nota-docente: "Docente responsável pela disciplina.",
  sumario: false,
)

= DESCRIÇÃO DO CASO

Em março de 2024, um sistema de inteligência artificial desenvolvido pela empresa TechLegal S.A. e utilizado por um escritório de advocacia emitiu uma peça processual contendo citações jurisprudenciais inexistentes — fenômeno denominado _hallucination_ — sem que os advogados responsáveis realizassem a devida conferência do conteúdo antes do protocolo. O documento foi juntado aos autos de uma ação de indenização, causando prejuízo processual ao cliente, que teve seu prazo para apresentação de contrarrazões comprometido em razão das providências necessárias para a correção do equívoco.

Diante desse cenário, surge a questão central: quem responde civilmente pelos danos causados ao cliente — o escritório de advocacia, a empresa desenvolvedora do sistema de IA, ou ambos, e em qual medida?

= IDENTIFICAÇÃO E ANÁLISE DO CASO

== DESCRIÇÃO DAS DECISÕES POSSÍVEIS

O deslinde da responsabilidade civil exige a análise das relações jurídicas envolvidas e dos regimes aplicáveis. A relação entre o escritório e o cliente é de natureza contratual, regida pelo Código Civil (arts. 389 e seguintes) e pelo Estatuto da OAB (Lei nº 8.906/1994). Já a relação entre o escritório e a empresa de tecnologia é igualmente contratual (licença de uso de _software_), ao passo que a responsabilidade do fornecedor perante o usuário final pode ser analisada à luz do Código de Defesa do Consumidor (Lei nº 8.078/1990).

As decisões passíveis de adoção pelos operadores do direito são:

+ Responsabilizar exclusivamente o escritório de advocacia, por culpa _in vigilando_ e por força da obrigação de meio assumida perante o cliente;
+ Responsabilizar solidariamente o escritório e a empresa TechLegal S.A., com fundamento na teoria do risco da atividade e nas normas consumeristas;
+ Responsabilizar apenas a empresa TechLegal S.A., caso reste demonstrado vício oculto do produto que impossibilitasse ao usuário detectar o erro.

== DESCRIÇÃO DOS ARGUMENTOS

=== Responsabilidade exclusiva do escritório de advocacia

O contrato de prestação de serviços advocatícios gera uma obrigação de meio, pela qual o profissional não garante o resultado, mas se compromete a atuar com diligência, técnica e lealdade (art. 34 do Estatuto da OAB). A utilização de ferramentas tecnológicas não transfere ao fornecedor do _software_ a responsabilidade pelo ato processual, que permanece sob a supervisão e a assinatura do advogado. Conforme o art. 186 do Código Civil:

#citacao-longa[
  Art. 186. Aquele que, por ação ou omissão voluntária, negligência ou imprudência, violar direito e causar dano a outrem, ainda que exclusivamente moral, comete ato ilícito.
]

Nessa perspectiva, a ausência de conferência do conteúdo gerado pela IA configura negligência profissional, atraindo a responsabilidade subjetiva do escritório pelo dano experimentado pelo cliente.

=== Responsabilidade solidária

A empresa TechLegal S.A. comercializa o sistema de IA como produto destinado ao mercado jurídico, assumindo o risco inerente à atividade (art. 927, parágrafo único, do Código Civil). Ademais, enquanto fornecedora de serviço, está sujeita ao CDC, que prevê responsabilidade objetiva por defeitos do serviço (art. 14). Se o sistema não alertou o usuário sobre a possibilidade de alucinação ou não disponibilizou mecanismo de verificação das fontes citadas, há defeito de informação (art. 6º, III, do CDC).

O escritório, por sua vez, responde solidariamente pelo fato do serviço prestado ao cliente final. A solidariedade decorre da cadeia de fornecimento prevista no art. 7º, parágrafo único, do CDC.

=== Responsabilidade exclusiva da empresa de tecnologia

Esta tese encontra menor amparo doutrinário, pois exigiria a demonstração de que o defeito do sistema era absolutamente imperceptível ao usuário profissional — ônus de difícil comprovação, considerando que advogados detêm conhecimento técnico para identificar jurisprudência duvidosa.

= DESCRIÇÃO DOS CRITÉRIOS E VALORES

+ *Segurança jurídica:* princípio que exige previsibilidade nas relações jurídicas e estabilidade nas decisões, de modo que os jurisdicionados possam conhecer antecipadamente as consequências de seus atos.
+ *Boa-fé objetiva:* dever de conduta leal e transparente entre as partes de uma relação jurídica, aplicável tanto ao contrato de advocacia quanto ao de licença de _software_ (art. 422 do Código Civil).
+ *Risco da atividade:* critério que justifica a responsabilidade objetiva daquele que, ao exercer atividade que gera risco para terceiros, deve responder pelos danos causados independentemente de culpa.
+ *Proteção do consumidor:* valor constitucional (art. 5º, XXXII, e art. 170, V, da CF/1988) que impõe ao fornecedor o dever de informação adequada e a responsabilidade pelos danos decorrentes de defeitos do produto ou serviço.

#referencias[
BRASIL. *Código Civil*. Lei nº 10.406, de 10 de janeiro de 2002. Diário Oficial da União, Brasília, DF, 11 jan. 2002.

BRASIL. *Código de Defesa do Consumidor*. Lei nº 8.078, de 11 de setembro de 1990. Diário Oficial da União, Brasília, DF, 12 set. 1990.

BRASIL. *Estatuto da Advocacia e da OAB*. Lei nº 8.906, de 4 de julho de 1994. Diário Oficial da União, Brasília, DF, 5 jul. 1994.

CAVALIERI FILHO, Sergio. *Programa de responsabilidade civil*. 14. ed. São Paulo: Atlas, 2022.

MARQUES, Claudia Lima. *Contratos no Código de Defesa do Consumidor*. 9. ed. São Paulo: Revista dos Tribunais, 2019.

MARQUES, Claudia Lima. *Comentários ao Código de Defesa do Consumidor*. 5. ed. São Paulo: Revista dos Tribunais, 2016.

TEPEDINO, Gustavo; BARBOZA, Heloisa Helena; MORAES, Maria Celina Bodin de. *Código Civil interpretado conforme a Constituição da República*. 3. ed. Rio de Janeiro: Renovar, 2014. v. 1.
]