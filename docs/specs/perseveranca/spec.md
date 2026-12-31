# Perseverança e afastamento da graça — contrato Lean aprovado

Portão 2 aprovado pelo usuário, incluindo as histórias alternativas, a distinção entre fé final e ininterrupta e os testes das seis famílias. O usuário aprovou no Portão 1 a [síntese bíblica e confessional, os limites e os dois complementos assembleianos](../../soteriologia/revisao-perseveranca.md). Reutilizam-se as consultas, edições, localizadores, interpretações e ressalvas da revisão. As premissas de aplicação, definições temporais e experiências de comparação abaixo foram aprovadas para esta implementação.

> Os que creem em Jesus Cristo são chamados a perseverar na fé nele até o fim, sustentados pela graça de Deus. Mesmo quem já crê pode cair em pecado. Quem se arrepende e volta a confiar em Cristo encontra nele perdão.

## 1. Perguntas e alcance

O que se pode concluir sobre a mesma pessoa hoje santificada? Que hipóteses permitem fornecer seu pertencimento a Cristo na vinda? As afirmações de conservação e de possível afastamento tratam da mesma população, do mesmo benefício e do mesmo horizonte? O que muda ao admitir retorno antes do fim?

Comparar testemunhas concretas, provas condicionais e refutações. Admitir coexistência, necessidade de uma premissa adicional ou incompatibilidade conforme o caso. Manter a perseverança indefectível e a perda final possível como questões de perfil. A certeza subjetiva, o pecado imperdoável, os decretos individuais, a psicologia do estado intermediário e o diagnóstico pastoral de indivíduos permanecem abertos.

## 2. Leituras

TheoLib/Scripture/Perseverance.lean importa apenas TheoLib.Core.Scripture. Usar PerseveranceBiblicalContext sobre Subject, christ, Claim, scripture, PerseverancePremises e perseverance_claim_holds. Cada sentido identifica o Cristo do texto. Separar atribuição e sentido. Distinguir os conjuntos de premissas efetivamente usados por resultado.

| Leitura aprovada | Função interpretativa |
|---|---|
| Hb 3.1–6,12–15 | Chamado a guardar a confiança até o fim e a exortar os irmãos diante do endurecimento. |
| 1Pe 1.3–9 | Guarda pelo poder de Deus mediante a fé, esperança e dependência da graça. |
| 1Co 10.1–13 | Advertência e provisão na tentação, com possibilidade de queda. Passar da advertência à possibilidade pessoal exige uma premissa de aplicação. |
| 1Jo 1.5–10 e 2.1–2 | Duas leituras. Confissão e perdão, pecado do fiel e advocacia de Cristo. |
| Lc 22.31–34,54–62 e Gl 6.1–2 | Caso particular de intercessão e retorno de Pedro e obrigação comunitária de restaurar com mansidão. Tratar os dois resultados separadamente. |
| Jo 10.24–30 | A promessa de vida e de não perecer tem como destinatárias as ovelhas de Jesus. Exigir identificação independente das ovelhas e explicitar como a promessa alcança o pertencimento final. |
| Jo 15.1–10 e Lc 8.11–15 | Duas leituras. Advertência sobre o ramo que não permanece e exemplo de fé temporária. Testar as identificações com o justificado. |
| Hb 6.4–12 e Gl 5.1–6 | Duas leituras. Testar separadamente o alcance da impossibilidade de renovação e a queda da graça ao buscar justificação na lei. Preservar a distinção entre os descritos em Hb 6.4–6 e os destinatários da confiança em 6.9. |
| 1Co 15.20–23 e 1Ts 4.13–18 | Reusar as leituras de primícias e reunião de Glorificação com o mesmo Cristo. Acrescentar aplicações específicas para quem morreu em Cristo e quem chegar vivo. |

Cada leitura controvertida conserva o que o texto afirma sobre seu próprio sujeito. Vincular esse sujeito à pessoa de um perfil requer hipótese identificável. As advertências podem funcionar como meios de preservação. A interpretação de que registram a possibilidade de perda definitiva terá de enunciar seus pressupostos.

## 3. Pessoa, tempo e alternativas

TheoLib/Soteriology/Perseverance.lean importa a camada bíblica e TheoLib.Soteriology.Glorification. Reutilizar O, C, TM, SM, R, J, S, G e K. Usar d para a morte de Cristo, r para a Ressurreição, a para o presente da pessoa, e para o termo de sua vida de fé e v para a vinda. Reusar R.precedes e a cronologia estrita existente. Exigir r anterior a a e a anterior a e nas testemunhas de continuidade deste recorte pós-pascal. Distinguir os casos por G.before p v.

- Morto. Exigir morte pessoal em e anterior a v. O pertencimento ao morrer é dyingInChrist p C.christ e. A pessoa que morreu em Cristo é incluída entre os seus em v por uma ponte própria. A morte do fiel pode ser distinta de d e a prova dispensa atos de fé entre e e v.
- Vivo. Exigir e = v, com a avaliação de fé na entrada da vinda e a transformação na chegada. A ponte dos vivos requer permanência na fé nesse termo. Preservar a possibilidade de chegar vivo sem morte anterior.

Usar histórias admissíveis com uma história atual admissível e o mesmo sujeito inicial. Fixar a pessoa, Cristo, os fatos relevantes até o presente e a classificação do caso final ao comparar alternativas de um mesmo teste. Modelar os fatos posteriores por história. A pessoa deve estar viva nos momentos de sua vida de fé usados nos testes. Exigir coerência do ponto inicial, ordem local, identificação do término e ocorrência efetiva dos casos quantificados. Indexar os resultados escatológicos de cada alternativa pelo modelo G daquela história. Usar uma instância fixa de G para a composição efetiva. Assim um modelo de perda possível não afirma que houve perda na história atual.

PerseveranceModel distingue confiança pessoal, ação sustentadora de Deus pela graça, vocação a permanecer, tentação, queda em pecado, arrependimento, confiança renovada, confissão do pecado, perdão por Cristo, permanência final e pertencimento. Relacionar o perdão à falta concreta da mesma pessoa. Permitir confiança renovada que coexistiu com fé subsistente. Separar o restabelecimento da confiança após interrupção da fé. Definir a permanência final por fé pessoal no termo e ligação à confiança inicial no mesmo Cristo. Para distinguir continuidade e retorno, nomear essa propriedade fé no termo e documentar sua ligação com cada sentido confessional de perseverar. Registrar continuamente fiel como predicado mais forte, exigindo fé em todo ponto relevante do intervalo. A presença de fé nos dois extremos admite interrupção. A conduta sem pecado constitui outra propriedade.

Separar chamados normativos, acontecimentos, possibilidades existenciais e garantias universais. Possível significa que existe uma história admissível com o fato. Garantido significa que toda história admissível o satisfaz. Fornecer testemunhas com antecedentes reais. Uma negação de garantia por si só não fornecerá testemunha de perda. A perda final de um benefício exige posse inicial e privação no termo. A tese de condenação requer ainda uma aplicação explícita sobre o destino. Para testar a perda total temporária exigir privação integral em algum momento posterior, mesmo havendo restauração.

## 4. Núcleo aprovado e aplicação

PerseveranceBridge exige o mesmo Cristo e regras separadas para cada aplicação. Usar as premissas bíblicas por leitura. Proibir um campo que forneça a confissão inteira ou a conclusão da Glorificação.

1. De [SanctificationConfession C J S d p](../../../TheoLib/Soteriology/Sanctification.lean) extrair a confiança de s.justified.faith e a renovação de s.renewed. Uma regra explícita identifica o exercício atual dessa confiança em a. O parâmetro d continua a identificar o fundamento histórico. Conservar a fé viva como hipótese própria para o serviço em amor.
2. Aplicar Hb 3 para obter o dever de perseverar na fé até e. Aplicar 1Pe 1 à renovação e à fé para afirmar o auxílio da graça na vida de fé presente e a dependência dessa graça para perseverar. A regra sobre o modo da guarda recebe a fé como premissa quando aplicada em outro momento.
3. Aplicar 1Co 10 com 1Jo 2 e uma regra sobre a exposição do crente à tentação. Construir uma alternativa admissível em que a mesma pessoa, inicialmente crente, cai em pecado entre o presente e o termo, em um momento estritamente intermediário. A possibilidade de pecar exige testemunha. Não tornar a queda efetiva uma premissa de toda história.
4. Em qualquer história admissível, dados pecado posterior, arrependimento dessa falta e confiança renovada em Cristo no retorno, explicitar como o arrependimento envolve confissão e aplicar 1Jo 1 e 2 ao perdão por Cristo. A confissão é interpretação da resposta arrependida. O perdão não obriga uma teoria comum sobre recuperação da justificação. Afirmar a regra condicional sem presumir que sempre haverá retorno.
5. Provar em separado o caso de Pedro com intercessão, queda e retorno e a obrigação de restaurar o irmão com mansidão. Testar o alcance de cada uma dessas conclusões.

PerseveranceConfession reúne o chamado até o fim, a sustentação presente e a dependência da graça, a possibilidade concreta de pecado e a promessa condicional de perdão. O resultado perseverance_of_sanctification deve construí-la para a mesma pessoa. O resultado forgiveness_after_return deve aplicá-la a uma queda e retorno ordenados. Exigir ainda um resultado que mostre resistência ao pecado e possibilidade de queda na mesma pessoa.

## 5. Continuidade até a Glorificação

Separar três passos para tornar visível a força de cada interpretação.

- Obter fé no termo por evidência fornecida ou derivá-la da garantia de um perfil cujas condições tenham sido demonstradas. A garantia aplica-se à história atual por sua admissibilidade. A identificação entre conservação de um benefício e permanência na fé exige premissa de perfil. Uma via alternativa que derive diretamente pertencimento a partir de um estado preservado deve declarar essa interpretação e dispensar apenas os passos cuja conclusão já foi demonstrada.
- Em belonging_of_perseverance usar o resultado comum, a permanência efetiva no termo, a vinda e a classificação da pessoa. Para o falecido aplicar a regra que liga fé no termo da vida a morrer em Cristo e depois a inclusão dos mortos em Cristo de 1Ts 4 entre os de Cristo em 1Co 15. Para o vivo aplicar a regra dos fiéis que ficam até a vinda. Derivar exatamente G.belongs p C.christ v. Cada passagem precisa da leitura e da respectiva regra. Impedir que o significado de permanecer seja definido por G.belongs.
- Em glorification_of_perseverance compor perseverance_of_sanctification, belonging_of_perseverance e [glorification_of_sanctification_and_resurrection](../../../TheoLib/Soteriology/Glorification.lean). Devolver a confissão comum, o pertencimento derivado e GlorificationConfession para a mesma pessoa. Preservar a Ressurreição de Cristo, as leituras, a ponte, a vinda, a ordem e K.additional p v. O teorema composto deve obter o pertencimento sem recebê-lo como argumento. Provar uma instância conjunta, com morto e vivo na mesma vinda, e pelo menos uma aplicação por garantia de perfil com antecedente demonstrado.

## 6. Comparação confessional

Criar TheoLib/Profiles/Perseverance.lean e módulos Perseverance em Augsburg, Westminster, Anglican, Bfm2000, Wesleyan, AssembliesOfGod e Comparison sob TheoLib/Profiles. O novo diretório AssembliesOfGod identifica o perfil dos EUA sem associar a edição de 2025 e o parecer de 2017 ao perfil Ag2015. Manter os perfis independentes entre si. Os artigos e seus vínculos estão na revisão aprovada. Os complementos assembleianos valem apenas para esta questão.

| Perfil | Hipótese própria e teste |
|---|---|
| Augsburgo V e XII | Admitir que o já justificado pode perder o Espírito. Instanciar perda e retorno. Testar que daí não se extrai automaticamente perda definitiva. Conservar o perdão ao arrependido. |
| Westminster XI.5 e XVII.1–3 | Distinguir continuidade do estado de justificação, aceitação em Cristo, chamado eficaz e santificação. Fazer explícita a identificação com o sujeito de XVII. Excluir queda total e final do estado de graça. Admitir falta grave prolongada com perda de consolo e restauração. Apresentar a via de XI.5 separada da aplicação de XVII. |
| Artigos anglicanos XVI e XVII | Modelar a possibilidade de afastamento da graça recebida e restauração. Distinguir o grupo dos que receberam o Espírito dos destinatários da promessa de eleição. Testar as consequências de igualar os grupos e de identificar os benefícios. |
| BFM 2000 IV e V | Identificar o verdadeiro crente mediante hipótese inicial independente do resultado. Testar em separado a cláusula sobre aceitos em Cristo e santificados. Preservar queda em pecado, dano ao consolo e guarda mediante fé. |
| Artigos metodistas VIII e XII e Confissão EUB IX e XI | Distinguir regenerado, justificado e inteiramente santificado. Testar afastamento e retorno possíveis, mesmo com necessidade de vigilância. Verificar se a perda definitiva exige tese adicional. |
| Assembleias de Deus, V §§5 e 9, Estatutos IX.B §1 e parecer de 2017 | Distinguir segurança vinculada à união viva, risco de perda para quem foi salvo e perdão no retorno. Representar a rejeição da impossibilidade de perda por uma alternativa de perda, declarando como interpretação a passagem da rejeição à possibilidade positiva. Testar separadamente se tal perda é terminal. Preservar o alcance próprio do parecer. |

Pergunta comparativa. Quando a conservação garantida e o afastamento possível podem ser sustentados no mesmo modelo? Para cada perfil registrar se fornece pertencimento, para quais pessoas e mediante quais hipóteses. Evitar identificar verdadeiro crente por perseverar no fim ou incluir o resultado desejado na condição adicional.

1. Construir uma história com queda grave e restauração compatível com conservação do estado de graça. Construir outra com perda temporária e retorno, testando coexistência com garantia apenas final e conflito com exclusão de perda total do mesmo benefício.
2. Manter distintos o sujeito inicial, o benefício protegido e o tempo da perda. Testar separadamente a troca de cada um. Demonstrar incompatibilidade se, para o mesmo sujeito, benefício e conjunto de histórias, a proteção universal cobrir o momento em que há testemunha de perda. Demonstrar a versão final para a perda no termo. Testar o que muda se os perfis admitem conjuntos diferentes de histórias.
3. Comparar Westminster e BFM com os Estatutos assembleianos. Verificar os efeitos de equiparar a pessoa uma vez salva aos destinatários de cada garantia e a perda da salvação à do estado protegido. Retirar uma identificação de cada vez. Repetir o teste de queda total para a perda do Espírito em Augsburgo e o afastamento anglicano e metodista, preservando seus termos próprios.
4. Testar Jo 10 com identificação de ovelha por critérios atuais e uma hipótese explícita que ligue a promessa a pertencimento. Em Jo 15 e Lc 8 variar a identificação de ramo ou ouvinte com o justificado. Em Hb 6 testar se a queda descrita equivale a qualquer pecado e se a impossibilidade de renovar se aplica ao caso restaurado. Em Gl 5 preservar a busca de justificação pela lei. Mostrar quais conclusões dependem das equiparações adicionais.

## 7. Controles e aceite

- Exibir modelos positivos habitados com duas pessoas beneficiárias, uma terceira fora do alcance e tempos distintos para início, queda, retorno e termo. Usar uma testemunha com fé subsistente e outra com interrupção. Incluir uma história sem queda e uma com falta sem retorno observado até o termo. A capacidade para resistir ao pecado e a possibilidade de pecar devem coexistir.
- Retirar cada leitura e regra de aplicação individualmente, mantendo as demais relevantes e refutando a conclusão afetada por testemunha. Incluir atribuição textual com sentido falso, Cristo divergente, troca de pessoa, troca de tempo e ordem invertida. Preservar as conclusões independentes nos controles auxiliares.
- Isolar arrependimento, confiança renovada, confissão, perdão e permanência. Testar perdão após queda seguido de novo afastamento possível no modelo reduzido. Verificar que o perdão de uma falta não implica perseverança futura. Omitir a ponte de morrer em Cristo e a de inclusão na vinda separadamente, conservando a prova do vivo. Fazer o inverso para a regra dos vivos.
- Preservar o [controle anterior](../../../tests/Glorification.lean#L350) e construir um modelo do núcleo comum com Santificação e fé viva, sem garantia de pertencimento. Variar K.additional independentemente, demonstrando pertencimento com ausência de confissão final no contramodelo. Distinguir a falha de uma condição suficiente da negação provada em uma interpretação.
- Auditar todos os teoremas públicos e controles nomeados com #print axioms, exigindo independência de axiomas. Proibir sorry, admit e postulados novos. Testar importação bíblica isolada, Soteriologia sem perfis, cada perfil sem seus pares e comparação sem legado ou agregadores. Manter o Core e os contratos anteriores.

No WSL, a partir da raiz, executar com avisos fatais:

```bash
lake build --wfail TheoLib.Scripture.Perseverance TheoLib.Soteriology.Perseverance TheoLib.Profiles.Comparison.Perseverance
lake env lean -DwarningAsError=true tests/PerseveranceScriptureImports.lean
lake env lean -DwarningAsError=true tests/PerseveranceImports.lean
lake env lean -DwarningAsError=true tests/Perseverance.lean
lake env lean -DwarningAsError=true tests/PerseveranceComparisonImports.lean
lake env lean -DwarningAsError=true tests/PerseveranceComparison.lean
lake env lean -DwarningAsError=true tests/Sanctification.lean
lake env lean -DwarningAsError=true tests/Glorification.lean
```

Executar também os seis testes de importação dos perfis com a mesma opção. Integrar agregadores e workflow, executar lake build --wfail TheoLib theolib, todos os tests/*.lean em lake env com avisos fatais e a demonstração ./.lake/build/bin/theolib. Registrar em docs/soteriologia/perseveranca-resultados.md as continuidades, os seis perfis, as premissas, os controles, as auditorias, os comandos efetivamente executados e os limites. Atualizar índice e plano. Implementação concluída e validada no WSL. [Resultados e limites](../../soteriologia/perseveranca-resultados.md).
