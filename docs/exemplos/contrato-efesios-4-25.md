# Contrato interpretativo aprovado: Efésios 4:25

Data: 10 de dezembro de 2026.

**Estado:** contrato interpretativo detalhado aprovado pelo usuário, implementado e validado localmente em 10/12/2026, sem consultar o GitHub. As [fichas dos resultados](efesios-4-25-resultados.md) registram definições, premissas, limites e a validação do build de 72 tarefas, dos doze arquivos de testes, dos dezoito controles novos e da demonstração. Esta entrega pertence à sexta etapa do [plano](../plano-longo-prazo.md#6-desenvolver-o-conteúdo-teológico-dos-módulos-atuais).

## 1. Objetivo e critérios de entrega

Construir um exemplo rastreável que aplique a [autoridade normativa de C1](../prolegomenos/contrato-autoridade-normativa.md) a uma interpretação delimitada de uma passagem real. O ganho é documentar a passagem entre texto, interpretação, representação e consequências condicionais. O kernel verificará a representação e as provas; não fará a exegese ou certificará a tradução.

O exemplo destina-se a leitores e mantenedores da biblioteca. Reutilizará `ScriptureModel`, `TeachingContext`, `TeachingNorm`, `ScriptureNormativeAuthority` e `ConformsToTeachingNorm`. Não alterará seus significados, o núcleo comum ou os módulos legados.

Mantêm-se as condições operacionais dos [fundamentos](../fundamentos/fundamentos.md): biblioteca local, manutenção pelo usuário, versões fixadas, builds pelo WSL, documentação em português e código/comentários em inglês. Não haverá servidor, dados pessoais, nova dependência ou nova meta de escala. O exemplo deve permanecer pequeno e integrar as verificações incrementais existentes.

## 2. Fonte, tradução e contexto

**Fonte primária:** [Efésios 4, Nova Almeida Atualizada, edição de 2017 da Sociedade Bíblica do Brasil, disponibilizada no YouVersion](https://www.bible.com/pt-PT/bible/1840/EPH.4.NAA). O capítulo e a identificação da edição foram conferidos diretamente em 10/12/2026. A NAA é a tradução deste exemplo; não uma escolha global do projeto.

**Localizador principal:** Efésios 4:25. Trecho curto: “fale a verdade com o seu próximo”. O versículo também contrapõe essa orientação à mentira e a fundamenta no pertencimento ao mesmo corpo.

**Contexto consultado:** 4:17–24 descreve uma mudança de vida associada à instrução em Cristo; 4:25–32 apresenta orientações de convivência. Essa moldura sustenta examinar o v. 25 como exortação comunitária, e não como descrição de que seus destinatários já agem corretamente.

As sínteses acima são paráfrases; as formulações e a quantificação abaixo são escolhas interpretativas adicionais. A primeira entrega não incluirá análise lexical de grego, crítica textual ou pesquisa de comentários. A leitura continuará revisável; não será apresentada como conclusão de uma revisão exegética independente.

## 3. Interpretação aprovada

**P — formulação positiva:** no recorte comunitário considerado, há dever de falar a verdade ao próximo.

**D — formulação negativa:** não é o caso que o dever de falar a verdade se aplica a todas as relações abrangidas pelo recorte comunitário.

D será exatamente `¬ P`, não a afirmação de que ninguém tem esse dever, de que todas as pessoas devem mentir ou de que uma exceção moral específica é admissível. Sua definição nega a proposição quantificada P; não estabelece uma regra de permissão ou resolve casos éticos particulares.

O exemplo seleciona as relações entre participantes da comunidade para representar uma aplicação restrita. Essa restrição não afirma que a passagem permite mentir a quem está fora da comunidade, nem que o conceito bíblico de próximo se limita aos membros dela. A aplicação mais ampla não será decidida por este modelo.

A orientação sobre abandonar a mentira e a razão relativa ao corpo serão documentadas, mas não receberão teoremas próprios nesta entrega. P representa somente o dever positivo selecionado; não toda a proposição complexa ou todo o conteúdo do versículo. O identificador formal nomeará esse recorte interpretado.

## 4. Alternativas de modelagem e decisão aprovada

| Alternativa | Benefício | Custo ou limite | Encaminhamento |
|---|---|---|---|
| Contexto pequeno de relações de fala, com dever e prática separados | Dá conteúdo verificável a P, permite testar escopo e desobediência e reutiliza C1 | Exige fornecer relações e justificar sua leitura | Aprovada e implementada |
| Um parâmetro arbitrário `P : Prop` com uma etiqueta de versículo | Exige pouco vocabulário | Não representa o contexto comunitário nem permite inspecionar dever e prática | Insuficiente para este exemplo |
| Teoria geral de atos de fala, verdade, mentira, exceções e obrigações | Permite análises éticas mais amplas | Excede o recorte aprovado e exige decisões adicionais | Adiar |

Registrar o exemplo em módulo próprio, com importação explícita, preserva a diferença entre a API geral e uma aplicação interpretativa particular. Reconsiderar a abstração quando uma segunda passagem demonstrar necessidade de compartilhar o vocabulário.

## 5. Vocabulário aprovado

No namespace `TheoLib.Examples.Ephesians425`, `CommunitySpeechContext` fornece:

| Campo | Tipo pretendido | Sentido |
|---|---|---|
| `Person` | `Type u` | Participantes possíveis do modelo |
| `member` | `Person → Prop` | Participação na comunidade considerada |
| `neighbor` | `Person → Person → Prop` | Relação de próximo selecionada para esta aplicação |
| `oughtSpeakTruthfullyTo` | `Person → Person → Prop` | Dever de falar a verdade nessa relação |
| `speaksTruthfullyTo` | `Person → Person → Prop` | Prática de fala verdadeira na situação representada |

São dados explícitos. Não se assume que as relações sejam universais, simétricas, reflexivas, preenchidas ou satisfeitas pela conduta. `neighbor` não define o conceito bíblico completo de próximo; identifica as relações cobertas pelo exemplo.

Definir duas propriedades inspecionáveis:

- `TruthfulSpeechRequired C`: para quaisquer `p` e `q`, se ambos são membros e `C.neighbor p q`, então `C.oughtSpeakTruthfullyTo p q`.
- `TruthfulSpeechPractice C`: sob as mesmas condições, `C.speaksTruthfullyTo p q`.

A primeira será P; a segunda permitirá controlar a diferença entre dever e conduta. O predicado de prática representa uma situação fornecida, não uma biografia completa ou uma avaliação histórica de uma igreja. O modelo não representa o conteúdo de cada enunciado ou verifica a verdade de uma fala real.

Não substituir P por `True`, por `ScriptureModel.affirmed` ou por `TeachingNorm.requiresEndorsement`. A obrigação de falar a verdade, a atribuição textual e a obrigação de endossar um ensinamento ocupam posições distintas.

## 6. Modelo escriturístico e ensinamentos

`scripture C` terá um identificador nomeado para a interpretação positiva do v. 25. Seu significado será `TruthfulSpeechRequired C`. O modelo atribuirá esse conteúdo à Escritura por um caso explícito de `affirmed`, documentado pela leitura das seções 2–3. Essa atribuição é uma entrada interpretativa revisável, não um resultado de leitura automática do texto.

`teachingContext C` terá três candidatos distintos:

| Candidato | Significado | No escopo? | Vínculo com o recorte de Ef 4:25 |
|---|---|---|---|
| `requireTruthfulSpeech` | P | Sim | `expresses` |
| `denyRequirement` | `¬ P` | Sim | `denies` |
| `unlinkedCandidate` | P | Sim | Nenhum vínculo fornecido |

Os dois primeiros nomes representam as paráfrases positiva e negativa documentadas. O terceiro é um controle técnico: a mesma proposição formal não basta para registrar proveniência ou vínculo interpretativo. Não será descrito como uma leitura alternativa efetivamente sustentada por alguma tradição.

As provas de alinhamento dos significados positivo e negativo serão diretas a partir das definições. Isso demonstra correspondência interna do modelo, não fidelidade exegética independente. Os vínculos serão especificados por casos sobre identificadores; não definidos por equivalência entre valores em `Prop`.

## 7. Hipóteses, política e consequências

A política `N : TeachingNorm (teachingContext C)` será parâmetro, com `hAuthority : ScriptureNormativeAuthority (scripture C) (teachingContext C) N` fornecida separadamente. Não se criará instância global para ela.

Foram implementadas quatro aplicações nomeadas dos teoremas existentes:

| Resultado do exemplo | Hipóteses adicionais aos dados `C` e `N` | Conclusão |
|---|---|---|
| `truthful_speech_endorsement_required` | `hAuthority`; atribuição, escopo e expressão construídos no exemplo | `N.requiresEndorsement requireTruthfulSpeech` |
| `denial_endorsement_forbidden` | `hAuthority`; atribuição, escopo e negação construídos no exemplo | `N.forbidsEndorsement denyRequirement` |
| `truthful_speech_endorsed_of_conformity` | As do primeiro resultado, posição `endorses` e `hConforms` | `endorses requireTruthfulSpeech` |
| `denial_not_endorsed_of_conformity` | As do segundo resultado, posição `endorses` e `hConforms` | `¬ endorses denyRequirement` |

Cada prova deverá aplicar a API de C1, mantendo `hAuthority` e, onde usada, `hConforms` na assinatura. Definir uma política de teste que satisfaz as leis prova apenas uma propriedade dessa política; não demonstra C1 a partir do versículo.

Nem autoridade nem conformidade fornecem P ou `TruthfulSpeechPractice C`. Para uma consequência semântica opcional, um controle usará `ScriptureTruthfulness (scripture C)` explicitamente e `affirmed_claim_holds`; isso dará P sob essa hipótese adicional. Não é necessário acrescentar outro teorema público para essa aplicação já disponível.

A primeira entrega não fornecerá as premissas A e B do piloto nem alegará que Ef 4:25 as estabelece. Também não as alterará ou reclassificará.

## 8. Controles de aceitação aprovados

Os controles deverão produzir testemunhas e contramodelos completos. Ausência de uma prova ou erro esperado do elaborador não substitui prova de uma distinção semântica.

| Nº | Controle | Evidência exigida |
|---|---|---|
| 1 | Aplicação com conteúdo efetivo | Modelo com dois membros distintos e ao menos uma relação de próximo entre eles; provar P e obter as duas conclusões normativas com a API de C1 |
| 2 | Endosso conforme | Fornecer uma política e uma posição conforme e aplicar os dois resultados sobre endosso |
| 3 | Desobediência à política | Posição que endossa a negação, com prova de que não é conforme à política; manter provada a autoridade dessa política |
| 4 | Endosso não implica prática | Modelo com P, autoridade e posição conforme, mas com uma relação abrangida em que a prática falha; provar `¬ TruthfulSpeechPractice C` |
| 5 | Semântica não está embutida na norma | Modelo artificial com relação abrangida e dever falso, portanto `¬ P`, mantendo autoridade e conformidade para a política escolhida; não atribuir esse contramodelo à Bíblia real |
| 6 | Veracidade adicional | Em modelo habitado com P provada, fornecer `ScriptureTruthfulness` e recuperar P pela API existente; distinguir essa dependência das provas normativas |
| 7 | Limite comunitário | Acrescentar terceiro participante fora da comunidade e uma relação envolvendo-o na qual o dever é falso; provar P e refutar sua extensão a todas as relações de próximo sem a condição de pertencimento |
| 8 | Escopo de ensino é uma condição própria | Variante do contexto de ensinamentos com os mesmos significados e vínculos, mas `inScope` falso; construir política sem exigências e autoridade satisfeita, mostrando que os resultados originais não são transferíveis a essa variante |
| 9 | Vínculo removido | Variante que retira somente a expressão do candidato positivo; construir autoridade com política que não exige seu endosso, preservando a proibição referente à negação |
| 10 | Equivalência não cria proveniência | Provar o alinhamento entre o candidato positivo e `unlinkedCandidate`, a ausência dos vínculos do segundo e a ausência de restrições sobre ele em uma política de teste |
| 11 | Negação exata | Verificar os significados P e `¬ P`; não traduzir a negação como obrigação de mentir, exceção localizada ou simples ausência de vínculo |
| 12 | Vacuidade identificada | Contexto sem relação abrangida em que P é satisfeita por vacuidade; contrastar com a testemunha habitada do controle 1 e não apresentar o caso vazio como evidência substantiva da interpretação |
| 13 | Independência e regressão | Importação explícita do exemplo; entradas gerais e núcleo não o carregam; legado preservado; os onze arquivos atuais continuam passando |
| 14 | Auditoria | Assinaturas, definições e dependências verificadas; quatro resultados públicos e todos os controles principais com asserções `#print axioms`; ausência de `sorry`, axiomas novos e instâncias de premissas |

Os modelos artificiais com P falsa ou prática falha servem para delimitar implicações lógicas. Não são afirmações sobre a falsidade do texto ou sobre a conduta de comunidades reais. O controle 7 tampouco autoriza conduta fora da comunidade; mostra apenas que o recorte escolhido não fornece a conclusão ampliada.

## 9. Organização e validação

- `TheoLib/Examples/Ephesians425.lean`: vocabulário local, duas propriedades, modelos de interpretação e quatro consequências condicionais; importar a API de autoridade existente.
- `tests/Ephesians425.lean`: testemunhas, contramodelos e auditorias. Acrescentar verificações negativas de exposição às entradas gerais nos testes de importação apropriados.
- Fichas próprias dos resultados, vinculadas a este contrato e à passagem consultada.
- Documentação de acompanhamento no inventário e no plano; atualização do README quando houver implementação.

O novo exemplo ficará disponível por importação específica. Não será reexportado por `TheoLib`, `TheoLib.Basic`, `TheoLib.Core` ou `TheoLib.Prolegomena`. O glob existente do Lake poderá compilá-lo sem importá-lo nessas entradas. Não é necessário mudar a demonstração atual.

Na implementação, executar build da biblioteca e do executável com `--wfail`, os doze arquivos de testes e a demonstração no WSL. Incluir o novo teste no workflow e preservar os filtros de caminhos. Não consultar GitHub ou CI remota; o usuário acompanhará a CI no VS Code após publicação autorizada.

O registro da validação local executada está nas [fichas dos resultados](efesios-4-25-resultados.md#validação). A verificação do desenho e dos links locais permanece distinta da comprovação de compilação e das provas executadas.

## 10. Decisões e limites aprovados

| Decisão | Estado | Motivo e consequência |
|---|---|---|
| Aplicar C1 a Ef 4:25, NAA, com contexto de 4:17–32 | Recorte aprovado pelo usuário | Passar de controles sintéticos a uma aplicação documentada, sem escolher tradução global |
| Quantificar o dever sobre relações entre membros no recorte | Aprovada e implementada | Permite um exemplo pequeno; não limita a ética bíblica a essas relações |
| Separar dever, prática e endosso | Aprovada e implementada | Evita inferir comportamento a partir da posição ensinada |
| Tratar a negação como `¬ P` | Aprovada e implementada | Mantém o vínculo negativo preciso e evita introduzir outra tese moral |
| Manter vínculos por identificadores e alinhamentos semânticos separados | Reutiliza a decisão aprovada em C1 | Proveniência interpretativa não resulta da equivalência lógica |
| Manter o exemplo sob importação explícita | Aprovada e implementada | A aplicação interpretativa não passa automaticamente a integrar a API geral ou o núcleo comum |

**Decisão registrada:** o usuário aprovou a formulação de P, a restrição comunitária, a relação `neighbor`, a separação da prática, a negação exata e os demais termos deste contrato antes da implementação. Não há nova classificação de consenso das seis famílias; o estado permanece exemplo interpretativo para uso condicional.

Suficiência, clareza, inerrância, cânon, uma teoria completa de mentira e exceções e a formalização integral do versículo continuam fora desta entrega. A sexta etapa permanece em andamento.
