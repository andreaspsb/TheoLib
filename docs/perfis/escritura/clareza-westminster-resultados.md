# Clareza em Westminster I.7: fichas dos resultados

Data: 11 de dezembro de 2026.

O usuário aprovou o [contrato parcial](contrato-clareza-westminster.md), incluindo iluminação na situação possível. A fonte é Westminster I.7, publicação OPC, lida em contexto de I.6–9; a interpretação e os limites estão na seção 1 do contrato. A [revisão das seis famílias](revisao-clareza-escrituras.md) permanece documental, sem novo consenso comum.

## Convenções e alcance

O vocabulário está em [Profiles/Clarity.lean](../../../TheoLib/Profiles/Clarity.lean), namespace `TheoLib.Profiles.Clarity`. O perfil e os dois teoremas estão em [Westminster/Clarity.lean](../../../TheoLib/Profiles/Westminster/Clarity.lean), namespace `TheoLib.Profiles.Westminster`.

As declarações são reexportadas por `TheoLib.Profiles`, `TheoLib` e `TheoLib.Basic`, sem premissas automáticas. O núcleo, Prolegômenos e os módulos legados permanecem independentes. O perfil de batismo de Westminster conserva seu arquivo e seu significado; não é ativado junto com clareza por uma instância global.

`C` fornece conteúdos e necessidade salvífica; `K` fornece leitores, exposições, situações e juízos interpretativos. Cada aplicação real deve justificar esses dados e seu domínio. O Lean não certifica a compreensão ou iluminação de pessoas reais nem a clareza de uma passagem apenas pelo identificador escolhido.

## D1 — Contexto de clareza

**Declaração:** `ClarityContext C`, estrutura de dados.

**Conteúdo:** domínios `Reader`, `Passage`, `Situation`, em universos independentes; classificações `learned` e `unlearned`; condição `dueUseOrdinaryMeans`; relações `clearlyPresents`, `passageAt`, `attainable`, `illuminatedAt`, `sufficientlyUnderstandsAt` e `actuallyUnderstands`.

**Fonte e interpretação:** seções 1 e 4 do contrato aprovado. Preserva a distinção entre conteúdo selecionado, exposição textual, condições do leitor e situação possível. O uso de situações é uma escolha operacional adicional, não uma tradução literal da confissão.

**Limites:** não define as classificações como complementos ou partição exaustiva. Não deriva uso de meios de erudição ou ausência de erudição. As relações não são preenchidas por nomes, buscas ou significado proposicional; seu sentido precisa ser justificado nas aplicações. Não há teoria completa de aprendizagem ou lógica modal neste contexto.

## D2 — Possibilidade testemunhada

**Declaração:** `CanAttainSufficientUnderstanding K r t`, definição em `Prop`.

**Conteúdo:** existe situação `s` alcançável pelo leitor, com iluminação nessa situação, exposição clara do conteúdo pela passagem ali selecionada e entendimento suficiente nessa situação.

**Fonte e interpretação:** seção 5 do contrato, aprovada incluindo o papel contextual de I.6. As quatro condições são mantidas explicitamente na testemunha.

**Limites:** não é `actuallyUnderstands r t`, não afirma iluminação atual e não prova que a situação ocorreu. Não representa que uso humano dos meios causa automaticamente ação do Espírito. Uma situação arbitrária sem alcançabilidade, iluminação, exposição pertinente ou entendimento não preenche a definição.

## H1 — Perfil parcial de Westminster

**Declaração:** `Westminster.ScriptureClarity C K`, registro em `Prop`.

**Conteúdo:** `clearExposition` exige exposição clara para cada conteúdo necessário; `understandingPossible` exige a possibilidade testemunhada quando há classificação abrangida, uso adequado dos meios e necessidade do conteúdo.

**Fonte e interpretação:** seção 6 do contrato, leitura parcial de Westminster I.7 em contexto de I.6–9.

**Hipóteses e limites:** as duas leis devem ser fornecidas. A exposição é preservada mesmo sem leitor elegível. Testemunhas podem variar entre conteúdos e leitores. O registro não exige uma exposição única universal, não representa clareza de toda passagem e não fornece aquisição efetiva, suficiência material ou normas de imposição.

## T1 — Exposição para o necessário

**Declaração:** `clear_exposition_of_necessary`.

**Enunciado:** sob o perfil explícito, cada candidato necessário à salvação possui uma exposição clara no domínio fornecido.

**Hipóteses:** `C`, `K`, `hClarity : ScriptureClarity C K`, candidato `t` e `hNecessary : C.necessaryForSalvation t`.

**Fonte e interpretação:** seção 7 do contrato; aplicação de `clearExposition`.

**Conclusão e limite:** `∃ p, K.clearlyPresents p t`. Não produz uma passagem real automaticamente nem uma única exposição que sirva a todos os conteúdos.

## T2 — Compreensão possível sob condições

**Declaração:** `can_attain_understanding_of_due_means`.

**Enunciado:** sob o perfil, um leitor abrangido que usa adequadamente os meios possui uma situação possível de entendimento suficiente de um conteúdo necessário.

**Hipóteses:** `C`, `K`, `hClarity`, leitor `r`, conteúdo `t`, `hReader : K.learned r ∨ K.unlearned r`, `hMeans : K.dueUseOrdinaryMeans r` e `hNecessary`.

**Fonte e interpretação:** seção 7 do contrato; aplicação de `understandingPossible`.

**Conclusão e limite:** `CanAttainSufficientUnderstanding K r t`, com as quatro provas de sua definição. Não remove condições nem transforma possibilidade em fato atual, concordância, fé, obediência ou salvação.

## Controles e correspondência com o contrato

[ScriptureClarity.lean](../../../tests/ScriptureClarity.lean) importa o agregado de perfis e fornece vinte e cinco resultados de controle. Seus modelos são sintéticos, sem avaliação de leitores ou ações do Espírito em pessoas reais.

| Grupo do contrato | Evidência principal |
|---|---|
| 1 — Caso habitado e aplicações públicas | `reader_enabled`, `profile`, `inhabited`, `clear_alpha`, `learned_possible`, `unlearned_possible` |
| 2 — Classificações | `unclassified_not_covered`, além das duas aplicações positivas |
| 3 — Meios como condição | `means_not_automatic` |
| 4 — Conteúdo necessário | `nonnecessary_not_covered` |
| 5 — Possibilidade e aquisição | `possibility_not_acquisition`, incluindo ponte atual→possível fornecida separadamente |
| 6 — Alcançabilidade | `profile_without_reach`, `arbitrary_situation_not_enough` |
| 7 — Iluminação | `profile_without_illumination`, `illumination_not_optional` |
| 8 — Entendimento suficiente | `profile_without_understanding`, `exposure_not_understanding` |
| 9 — Testemunhas variáveis | `no_single_exposition` |
| 10 — Passagens não uniformes | `passages_not_uniform` |
| 11 — Endosso distinto | `capacity_not_agreement` |
| 12 — Independência de S1 | `sufficiency_without_clarity`, `clarity_without_sufficiency` |
| 13 — Norma e prática | `clarity_not_norm_or_practice` |
| 14 — Vacuidade e primeira lei | `no_eligible_profile`, `exposition_not_vacuous`, em contraste com `inhabited` |
| 15 — Ausência de premissa automática | `profile_not_automatic`, verificações das entradas e isolamento |
| 16 — Auditoria | Asserções dos dois teoremas e dos vinte e cinco controles |

Nos modelos negativos dos grupos 6–8, o uso adequado dos meios é falso: a lei de possibilidade não exige a conclusão nesses casos, e a lei de exposição continua provada. A ausência de testemunha é demonstrada em cada caso, não inferida de uma tentativa de prova que falhou.

O caso sem leitores classificados demonstra a vacuidade da segunda lei; outro caso sem leitores classificados, mas sem exposição para conteúdo necessário, refuta o perfil pela primeira lei. Isso preserva a independência do papel da exposição e evita usar vacuidade como evidência substantiva de entendimento.

As asserções de ausência de axiomas não eliminam as premissas explícitas. Não há instância que selecione o perfil ou preencha relações de iluminação, compreensão ou clareza.

## Validação

**Validação local concluída em 11/12/2026:** passaram no WSL o build da biblioteca e do executável (90 tarefas), os quinze arquivos de testes e a demonstração, com avisos tratados como erros. Os vinte e cinco controles novos e os dois teoremas públicos passaram em vinte e sete asserções de ausência de axiomas. O teste inicial falhou pela ausência da nova API, antes da implementação.

As verificações confirmaram exposição pela raiz, entrada de conveniência e agregado de perfis; coexistência com o legado explícito; isolamento de núcleo/Prolegômenos; e manutenção da importação explícita do exemplo de Efésios. Os testes anteriores de S1, imposição e batismo continuaram passando.

O workflow inclui o novo arquivo e conserva os filtros de caminhos. A documentação foi integrada ao índice; referências locais e caminhos documentais nos comentários Lean foram conferidos. Não há novos axiomas, instâncias de premissas ou provas incompletas.

O GitHub e a CI remota não foram consultados. O recorte aprovado está implementado e validado sob as hipóteses declaradas; a sexta etapa permanece em andamento, e CL1 não foi promovida ao núcleo comum das seis famílias.
