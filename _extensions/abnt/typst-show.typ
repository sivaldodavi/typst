#show: doc => abnt-doc(
$if(title)$
  titulo: "$title$",
$endif$
  numeracao: $if(abnt-numeracao)$"$abnt-numeracao$"$else$"1"$endif$,
  numeracao-secoes: $if(abnt-numeracao-secoes)$"$abnt-numeracao-secoes$"$else$"1.1"$endif$,
  pagina-inicial: $if(abnt-pagina-inicial)$$abnt-pagina-inicial$$else$none$endif$,
  quebra-secoes: $if(abnt-sem-quebra-secoes)$false$else$true$endif$,
  entrelinha: $if(abnt-entrelinha)$$abnt-entrelinha$$else$1.04em$endif$,
  sumario: $if(abnt-sumario)$true$else$false$endif$,
$if(abnt-fonte)$
  fonte: "$abnt-fonte$",
$endif$
$if(abnt-capa)$
  capa: (
    instituicao: "$abnt-instituicao$",
    curso: "$abnt-curso$",
    titulo: "$title$",
    subtitulo: "$abnt-subtitulo$",
    autores: ($for(abnt-autores)$"$abnt-autores$",$endfor$),
    dados: ($for(abnt-dados)$"$abnt-dados$",$endfor$),
    natureza: "$abnt-natureza$",
    orientador: "$abnt-orientador$",
    local: "$abnt-local$",
    ano: "$abnt-ano$",
    folha-rosto: $if(abnt-folha-rosto)$true$else$false$endif$,
  ),
$endif$
  doc,
)
