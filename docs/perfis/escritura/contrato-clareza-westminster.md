# Contrato aprovado: clareza em Westminster I.7

Data: 11 de dezembro de 2026.

**Estado:** contrato detalhado aprovado pelo usuário, incluindo iluminação na situação possível, implementado e validado localmente em 11/12/2026. As [fichas dos resultados](clareza-westminster-resultados.md) registram o build de 90 tarefas, os quinze arquivos de testes, os vinte e cinco controles novos com vinte e sete auditorias e a demonstração. O GitHub não foi consultado.

Este contrato continua a [revisão documental das seis famílias](revisao-clareza-escrituras.md) e a sexta etapa do [plano](../../plano-longo-prazo.md). O recorte é um perfil parcial de um documento identificado, não uma formulação acrescentada ao núcleo comum.

## 1. Fonte e tradução operacional

Fonte: [Confissão de Westminster, publicação OPC, I.7, em contexto de I.6–9][W], reconferida em 11/12/2026. Síntese em paráfrase:

- I.7 seleciona o necessário conhecer, crer e observar para a salvação, com exposição suficientemente clara em alguma parte da Escritura.
- Instruídos e não instruídos podem alcançar compreensão suficiente mediante uso adequado dos meios ordinários; não se afirma clareza igual de tudo para todos.
- I.6 preserva iluminação interior para o entendimento salvífico; I.8–9 tratam tradução e interpretação por passagens mais claras.

**Escolha adicional aprovada:** representar a possibilidade por situações de aprendizagem declaradas alcançáveis, com exposição pertinente, iluminação e entendimento suficiente nessa situação. Isso explicita uma leitura de I.7 em contexto de I.6. Não é uma transcrição literal nem uma demonstração da atuação do Espírito a partir do uso humano de meios.

Os critérios das relações fornecidas continuarão documentais e revisáveis. O Lean verificará consequências do modelo e das premissas, sem certificar exegese, clareza de passagens reais ou compreensão de pessoas reais.

## 2. Objetivo e fronteira

Representar duas afirmações restritas: existência de exposição clara para cada conteúdo necessário e possibilidade condicionada de compreensão suficiente pelos leitores abrangidos.

Separar possibilidade de aquisição efetiva, clareza de suficiência material e compreensão de assentimento ou concordância. Não modelar nesta entrega salvação de pessoas, um processo completo de aprendizagem ou graus numéricos de clareza.

Preservar os [fundamentos](../../fundamentos/fundamentos.md): biblioteca pública, documentação em português, código/comentários em inglês, manutenção pelo usuário, versões fixadas e validação local no WSL. Sem novo serviço, dependência, dados pessoais ou meta de escala. Os demais perfis, o núcleo e o legado conservam suas APIs.

## 3. Alternativas e decisão aprovada

| Alternativa | Benefício | Limite | Encaminhamento |
|---|---|---|---|
| Situações alcançáveis e resultados condicionados, com testemunhas explícitas | Permite distinguir possível e atual e controlar exposições e qualificadores | Exige justificar o sentido das situações e relações fornecidas | Aprovada e implementada |
| Apenas um campo primitivo chamado `canUnderstand` | Vocabulário menor | O nome sozinho não explica o que a possibilidade significa ou a distingue da aquisição | Insuficiente para este contrato |
| Sistema geral de mundos possíveis, modalidades e aprendizagem temporal | Pode expressar propriedades mais amplas | Introduz escolhas sem necessidade neste primeiro exemplo | Adiar |

O desenho usa lógica ordinária sobre dados fornecidos. A existência de uma situação declarada alcançável é uma interpretação limitada de possibilidade, não uma formalização completa de lógica modal, de capacidade humana ou de pedagogia.

## 4. Conteúdos, leitores, exposições e situações

Reutilizar `C : SalvationTeachingContext`, de [Profiles/Salvation.lean](../../../TheoLib/Profiles/Salvation.lean). `C.Teaching` e `C.necessaryForSalvation` identificam os conteúdos selecionados. Sua aplicação ao necessário conhecer, crer e observar deve ser justificada em cada exemplo; não se presume que um catálogo finito esgote o documento.

`ClarityContext C`, no namespace `TheoLib.Profiles.Clarity`, fornece universos independentes para os três novos domínios:

| Campo | Tipo pretendido | Interpretação |
|---|---|---|
| `Reader` | `Type v` | Leitores candidatos do modelo |
| `Passage` | `Type w` | Identificadores de exposições escriturísticas, documentadas nas aplicações |
| `Situation` | `Type x` | Situações possíveis de aprendizagem, sem identificação automática com a situação atual |
| `learned`, `unlearned` | `Reader → Prop`, cada | Classificações fornecidas, conforme a leitura adotada dos grupos da fonte |
| `dueUseOrdinaryMeans` | `Reader → Prop` | Uso adequado dos meios ordinários no contexto avaliado |
| `clearlyPresents` | `Passage → C.Teaching → Prop` | A exposição apresenta o conteúdo com clareza suficiente para o recorte |
| `passageAt` | `Situation → Passage` | Exposição utilizada na situação |
| `attainable` | `Reader → Situation → Prop` | A situação é alcançável pelo leitor no modelo |
| `illuminatedAt` | `Reader → Situation → Prop` | Iluminação representada nessa situação possível |
| `sufficientlyUnderstandsAt` | `Reader → C.Teaching → Situation → Prop` | Entendimento suficiente do conteúdo nessa situação |
| `actuallyUnderstands` | `Reader → C.Teaching → Prop` | Aquisição efetiva na situação atual considerada, separada da possível |

As classificações não serão definidas silenciosamente como complementos, partição exaustiva ou graus acadêmicos. Um candidato técnico fora de ambas serve para delimitar a regra do modelo, não para afirmar uma terceira categoria humana da confissão. Também não se presume disjunção ou equivalência entre falta de erudição, analfabetismo e incapacidade cognitiva.

`dueUseOrdinaryMeans` é um juízo a justificar, não a mera ocorrência de leitura. O contrato não oferece um catálogo exaustivo dos meios nem infere esse uso de `learned` ou `unlearned`.

`attainable` deve representar situações admissíveis para o leitor, não qualquer cenário imaginável ou uma cópia da conclusão desejada. `sufficientlyUnderstandsAt` deve ser justificado como entendimento do conteúdo interpretado, não definido como concordância, classificação de necessidade ou a própria possibilidade.

Nenhuma dessas relações é derivada automaticamente do texto, de `C.meaning`, dos nomes dos tipos ou de campos existentes de fundamento. O modelo não afirma que compreender significa concordar com toda interpretação proposta por uma igreja.

## 5. Sentido operacional de possibilidade

`CanAttainSufficientUnderstanding K r t`, para `K : ClarityContext C`, é definida como a existência de uma situação `s` com quatro provas:

1. `K.attainable r s`;
2. `K.illuminatedAt r s`;
3. `K.clearlyPresents (K.passageAt s) t`;
4. `K.sufficientlyUnderstandsAt r t s`.

O conteúdo formal será uma existência com conjunções, não `K.actuallyUnderstands r t`. A iluminação da testemunha diz respeito à situação possível representada; não fornece iluminação atual ou assegura que uma situação foi efetivamente realizada.

Não se afirmará que meios ordinários causam iluminação ou que sua ocorrência prova fé, obediência, regeneração ou salvação. A lei do perfil, quando fornecida, produzirá uma testemunha condicional do modelo inteiro. A relação causal ou a ordem completa da aplicação da salvação permanece fora do contrato.

Nenhuma passagem será automaticamente classificada como clara ou inspirada apenas por pertencer a `Passage`. Referência bíblica, conteúdo interpretado, clareza atribuída e critérios de entendimento precisarão de proveniência documental em aplicações reais. Os controles iniciais usarão identificadores sintéticos.

## 6. Duas leis do perfil parcial

`TheoLib.Profiles.Westminster.ScriptureClarity C K : Prop` fornece:

| Campo | Hipóteses | Conclusão |
|---|---|---|
| `clearExposition` | `t : C.Teaching`, `C.necessaryForSalvation t` | `∃ p : K.Passage, K.clearlyPresents p t` |
| `understandingPossible` | `r : K.Reader`, `t : C.Teaching`, `K.learned r ∨ K.unlearned r`, `K.dueUseOrdinaryMeans r`, `C.necessaryForSalvation t` | `CanAttainSufficientUnderstanding K r t` |

O registro será uma premissa explícita, sem axiomas ou instâncias globais. A primeira lei não exige haver leitor elegível no domínio, preservando a afirmação de exposição independentemente de um caso de compreensão.

As testemunhas podem variar entre conteúdos e leitores. O desenho não exige uma única passagem que exponha todo o necessário ou uma única situação que sirva a todos. Também não conclui que toda passagem apresenta claramente qualquer conteúdo.

O contrato não formaliza uma métrica de desigualdade de clareza nem uma tese de obscuridade de passagens específicas. O limite inicial será demonstrar, por controles, que as leis propostas não produzem uniformidade universal. Não se afirma que esse registro resume todo I.7 ou todo o capítulo I.

## 7. Duas consequências públicas implementadas

No namespace `TheoLib.Profiles.Westminster`:

| Teorema | Hipóteses explícitas | Conclusão |
|---|---|---|
| `clear_exposition_of_necessary` | `C`, `K`, `hClarity : ScriptureClarity C K`, `t`, `hNecessary : C.necessaryForSalvation t` | Existência de exposição clara para `t` |
| `can_attain_understanding_of_due_means` | `C`, `K`, `hClarity`, `r`, `t`, `hReader : K.learned r ∨ K.unlearned r`, `hMeans : K.dueUseOrdinaryMeans r`, `hNecessary` | `CanAttainSufficientUnderstanding K r t` |

O primeiro aplica a lei de exposição. O segundo aplica a lei de possibilidade e fornece testemunhas verificáveis. Não acrescentar um teorema que conclua aquisição efetiva, concordância ou salvação, nem um converso sobre a necessidade dos conteúdos claros.

Uma ponte de coerência entre aquisição atual e possibilidade, se usada em um exemplo, será fornecida separadamente como `∀ r t, K.actuallyUnderstands r t → CanAttainSufficientUnderstanding K r t`. Não será uma terceira lei confessional ou uma instância global. O controle central deverá continuar refutando a passagem inversa mesmo quando essa ponte estiver satisfeita.

## 8. Independência dos contratos existentes

`SalvationContentSufficiency` afirma fundamento para o necessário; não fornece leitor, exposição clara ou situação alcançável. O novo perfil não preenche `ArticlesGrounding`, `EubGrounding` ou uma lei de suficiência material.

Da mesma forma, possibilidade de entender não fornece política de imposição, endosso de ensinamentos ou conformidade efetiva. C1, S1, os limites à imposição e o novo perfil podem ser usados em uma mesma aplicação somente com suas premissas e eventuais pontes fornecidas explicitamente.

Não transportar a formulação de Westminster para os perfis anglicano, metodista, EUB, batista ou assembleiano. A [revisão comparativa](revisao-clareza-escrituras.md) conserva seus apoios e questões em aberto.

## 9. Controles previstos

Os controles serão modelos sintéticos. Não classificarão leitores, ações do Espírito ou passagens reais sem documentação própria.

| Nº | Controle | Evidência exigida |
|---|---|---|
| 1 | Caso habitado | Dois leitores distintos, um classificado como instruído e outro como não instruído, conteúdos necessários e exposições concretas; provar as duas leis e aplicar ambos os teoremas |
| 2 | Qualificadores de leitura | Casos das duas alternativas de `hReader`, sem definir uma como simples negação da outra; candidato técnico não classificado sem conclusão automática |
| 3 | Meio ordinário é condição | Leitor classificado sem `dueUseOrdinaryMeans`, com possibilidade falsa, preservando o perfil nos demais casos; não derivar o uso de meios da classificação |
| 4 | Necessidade é condição | Conteúdo não necessário sem exposição clara ou possibilidade, preservando as leis para os conteúdos necessários |
| 5 | Possibilidade não é aquisição | Testemunha com as quatro provas de possibilidade e `¬ actuallyUnderstands`, mantendo também a ponte separada atual→possível |
| 6 | Situação não alcançável | Há entendimento representado em situação inacessível, mas nenhuma testemunha de possibilidade para o leitor em um caso não coberto pela lei; não basta escolher um cenário arbitrário |
| 7 | Iluminação preservada | Situação alcançável com exposição clara e entendimento representado, mas sem iluminação; mostrar que esses três dados isolados não preenchem a definição de possibilidade |
| 8 | Critério de entendimento não é só exposição | Situação alcançável e iluminada, com exposição clara, mas sem entendimento suficiente; ausência de testemunha no caso não coberto pela lei |
| 9 | Exposições variam | Dois conteúdos necessários com exposições claras diferentes; perfil satisfeito e refutação de uma única exposição clara para ambos |
| 10 | Passagens não uniformes | Acrescentar exposição que não apresenta claramente um conteúdo necessário; refutar clareza de toda passagem sem refutar o perfil |
| 11 | Capacidade não garante acordo | Leitores abrangidos com possibilidade e testemunhas, mas predicados de endosso distintos fornecidos no teste; não definir concordância como compreensão |
| 12 | Clareza e suficiência distintas | Modelos habitados que satisfaçam suficiência sem o novo perfil, e o novo perfil sem uma lei de suficiência fornecida para determinado fundamento |
| 13 | Proibição e prática não fornecidas | Manter o perfil com política ou prática que não satisfaça o limite à imposição; não transportar conclusões normativas sem premissa própria |
| 14 | Vacuidade delimitada | Exibir ausência de conteúdos necessários ou de leitores elegíveis como casos de vacuidade, sem substituir a testemunha habitada do controle 1; preservar separadamente o papel da primeira lei |
| 15 | Sem fornecimento automático e regressão | Contexto que refuta `ScriptureClarity`, assinaturas explícitas, nenhuma instância; núcleo e Prolegômenos independentes, legado preservado e regressão dos quatorze arquivos atuais de testes |
| 16 | Auditoria | Provas completas, asserções de dependências dos dois teoremas e dos controles principais, sem `sorry`, novos axiomas ou pressuposição de decidibilidade |

Nos controles 6–8, a ausência de testemunha deverá ser provada. Não usar uma falha do elaborador como contramodelo. Os casos negativos ficarão fora de alguma condição da lei, ou refutarão o perfil explicitamente, evitando alegar simultaneamente suas hipóteses e a negação de sua conclusão.

Os dados de iluminação nos modelos são juízos formais condicionais; não uma avaliação espiritual de pessoas reais. Nenhum teste converterá discordância em má-fé ou ausência do Espírito.

## 10. Organização e validação

- `TheoLib/Profiles/Clarity.lean`: contexto e definição de possibilidade; reutilizar `SalvationTeachingContext`, sem alterar seus campos.
- `TheoLib/Profiles/Westminster/Clarity.lean`: registro parcial e dois teoremas condicionais. Manter o perfil de batismo separado.
- `TheoLib/Profiles.lean`: reexportação dos novos módulos, sem selecionar suas premissas.
- `tests/ScriptureClarity.lean`: modelos, controles e auditorias; atualizar verificações de exposição pública e isolamento pertinentes.
- Fichas documentais próprias, com fonte, interpretação, assinatura, hipóteses, limites e validação executada quando houver implementação.

As entradas públicas poderão mencionar o novo perfil como os demais. `TheoLib.Core` e `TheoLib.Prolegomena` permanecerão independentes; Efésios continuará sob importação explícita. Não mudar o executável, as dependências ou a toolchain.

Na validação executada, passaram o build da biblioteca e do executável com `--wfail`, os quinze arquivos de testes e a demonstração no WSL. O teste foi incluído no workflow, preservando os filtros de caminhos. O usuário poderá acompanhar a CI no VS Code após publicação autorizada, sem consulta ao GitHub nesta tarefa.

## 11. Decisões e limites aprovados

| Item | Estado | Motivo e limite |
|---|---|---|
| Contrato parcial de possibilidade condicionada em Westminster I.7 | Aprovado e implementado | Desenvolve a revisão sem presumir tese comum das seis famílias |
| Situações alcançáveis como testemunhas de possibilidade | Aprovado e implementado | Distingue possibilidade de aquisição sem sistema modal completo |
| Exposições e situações com domínios próprios | Aprovado e implementado | Preserva localização textual e ordem dos quantificadores |
| Iluminação na situação possível | Aprovado explicitamente pelo usuário e implementado | Explicita a leitura contextual de I.6 sem concluir ocorrência atual ou causalidade dos meios |
| Classificações e uso adequado de meios fornecidos separadamente | Aprovado e implementado | Evita condições ocultas e conclusões sobre todos os candidatos |
| Duas leis, dois teoremas e dezesseis grupos de controles | Aprovado e implementado | Mantém existência de exposição e possibilidade condicionada distinguíveis |

**Decisão registrada:** o usuário aprovou o sentido das situações alcançáveis, a iluminação na testemunha possível, os critérios de entendimento suficiente, o alcance das classificações e a ausência de uma lei de aquisição efetiva, antes da implementação.

A validação local executada está nas [fichas dos resultados](clareza-westminster-resultados.md#validação), separada da conferência interpretativa e documental. A sexta etapa permanece em andamento; a classificação comum de CL1 e os demais temas continuam pendentes.

[W]: https://www.opc.org/wcf.html
