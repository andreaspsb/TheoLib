# Contrato aprovado: limites à imposição como necessário à salvação

Data: 10 de dezembro de 2026.

**Estado:** contrato detalhado aprovado pelo usuário, implementado e validado localmente em 10/12/2026, sem consultar o GitHub. As [fichas dos resultados](limites-imposicao-salvacao-resultados.md) registram declarações, fontes, premissas, limites e a validação do build de 84 tarefas, dos treze arquivos de testes, das vinte e nove auditorias novas e da demonstração.

Esta entrega integra a sexta etapa do [plano](../../plano-longo-prazo.md#6-desenvolver-o-conteúdo-teológico-dos-módulos-atuais), após a [revisão da suficiência](revisao-suficiencia-escrituras.md). A aprovação da tradução formal é para uso condicional nos perfis documentais selecionados; não promove S1–S3 ao núcleo comum.

## 1. Objetivo e recorte

Formalizar uma restrição normativa: um ensinamento sem fundamento escriturístico, no sentido fornecido pelo documento representado, não deve ser imposto ou ensinado **como necessário à salvação**.

O domínio será o dos ensinamentos candidatos identificados no modelo. A política representa exigências normativas de um contexto de ensino; uma posição efetiva representa a prática observada ou estipulada de apresentar ensinamentos como requisitos salvíficos. Nenhuma delas será atribuída automaticamente a uma comunidade real.

O recorte seleciona a cláusula salvífica das fontes. A restrição paralela sobre artigos de fé permanece documentada, mas não será identificada com ela nem formalizada neste incremento. Também não serão formalizadas a suficiência material integral de S1 ou as formulações amplas de fé e prática de S3.

Mantêm-se os [fundamentos](../../fundamentos/fundamentos.md): biblioteca pública, manutenção pelo usuário, documentação em português, nomes e comentários em inglês, versões fixadas e validação local no WSL. Não há nova dependência, interface, serviço, dados pessoais ou requisito de escala.

## 2. Fontes e passagem ao formalismo

As três publicações foram conferidas diretamente em 10/12/2026, incluindo a reconferência para este desenho. As sínteses são paráfrases; as regras formais são interpretações operacionais propostas.

| Documento e edição | Localizador e conteúdo relevante | Recorte proposto |
|---|---|---|
| [Trinta e Nove Artigos, Book of Common Prayer, publicação Church of England][A] | VI: aquilo que não se lê na Escritura nem pode ser por ela provado não deve ser exigido como artigo de fé ou considerado necessário à salvação | Selecionar o limite salvífico. Representar fundamento por uma alternativa entre conteúdo lido e conteúdo que pode ser provado pela Escritura |
| [Artigos de Religião metodistas, UMC, página identificada como Book of Discipline 2020/2024][M] | V: apresenta a mesma cláusula de leitura/prova e a restrição relativa a artigos de fé e necessidade salvífica | Mesmo formato operacional restrito, com atribuição documental própria; não declarar identidade integral das duas tradições |
| [Confissão EUB, UMC, página identificada como Book of Discipline 2016][E] | IV: o que não é revelado na Escritura ou estabelecido por ela não deve ser constituído artigo de fé nem ensinado como essencial à salvação | Selecionar o ensino como essencial à salvação. Preservar os dois predicados de fundamento próprios dessa redação |

Os Artigos anglicanos XX–XXI, consultados na revisão, dão contexto à limitação eclesial. A possibilidade de regras de outra natureza não será tratada como imposição salvífica. O contrato não esgota poderes eclesiais, cânon ou a doutrina completa de nenhum desses documentos.

**Escolha interpretativa explícita:** tratar “não deve ser considerado/exigido como necessário” e “não deve ser ensinado como essencial” por uma proibição de apresentação normativa do ensinamento como requisito salvífico. O modelo não controla pensamento privado, assentimento interno de cada pessoa ou estado espiritual de quem ensina.

## 3. Alternativas e decisão aprovada

| Alternativa | Benefício | Custo ou limite | Encaminhamento |
|---|---|---|---|
| Lei condicional reutilizável, com fundamentos e registros documentais separados | Explicita a restrição e preserva as diferentes redações de fundamento | Exige fornecer cada lei e justificar os dados | Aprovada e implementada |
| Identificar fundamento a `TeachingContext.expresses` de C1 | Reutiliza imediatamente um campo existente | Expressão de uma afirmação não representa todas as formas de prova ou estabelecimento; mudaria o significado da API | Rejeitada |
| Assumir toda a suficiência material e derivar a restrição | Poderia integrar uma teoria maior | Introduz S1 e uma ponte normativa adicional, excedendo o recorte aprovado | Adiar |

O novo vocabulário terá parâmetros explícitos. A lei genérica não será apresentada como crença comum das seis famílias; é uma forma lógica reutilizável cujas provas documentais são fornecidas separadamente.

## 4. Conteúdo, necessidade e fundamento

`SalvationTeachingContext`, no namespace `TheoLib.Profiles.Salvation`, fornece:

| Campo | Tipo pretendido | Significado |
|---|---|---|
| `Teaching` | `Type u` | Identificadores de ensinamentos candidatos |
| `meaning` | `Teaching → Prop` | Significado formal atribuído ao ensinamento |
| `necessaryForSalvation` | `Teaching → Prop` | Juízo fornecido de necessidade salvífica do conteúdo |

Não impor relação automática entre esses campos. Em especial, verdade não é necessidade salvífica, necessidade não é imposição efetiva e o nome de um ensinamento não comprova sua fonte.

Dois registros de dados são parametrizados por `C : SalvationTeachingContext`:

| Registro | Campos | Predicado derivado |
|---|---|---|
| `ArticlesGrounding C` | `readInScripture`, `provableFromScripture`, ambos `C.Teaching → Prop` | `supported t := readInScripture t ∨ provableFromScripture t` |
| `EubGrounding C` | `revealedInScripture`, `establishedByScripture`, ambos `C.Teaching → Prop` | `supported t := revealedInScripture t ∨ establishedByScripture t` |

Os nomes `supported` terão qualificação pelos respectivos registros. Ler, poder provar, revelar e estabelecer são juízos interpretativos sobre o fundamento real representado; não indicadores de que uma busca encontrou uma entrada. Uma prova Lean de `provableFromScripture t` apenas satisfaz o juízo formal fornecido: o campo não é um mecanismo automático de exegese ou um sistema de derivação já construído.

Cada aplicação deverá identificar textos, argumentos e critérios que justificam esses juízos. Os registros não definem fundamento por `meaning t`, equivalência proposicional ou endosso. Também não igualam os dois sentidos de `supported`: relacioná-los exigiria hipóteses explícitas próprias da aplicação.

`ScriptureModel` e `TeachingContext` podem fundamentar uma aplicação futura mediante pontes documentadas. Este incremento não os torna obrigatórios nem muda seus campos: eles não fornecem, por si, um catálogo completo de fundamentos para o novo domínio.

## 5. Norma e lei condicional

`SalvationImpositionNorm C` fornece o campo de dados:

`forbidsAsNecessary : C.Teaching → Prop`.

O campo significa proibição de apresentar o ensinamento como requisito necessário à salvação. Não significa `¬ C.meaning t`, `¬ C.necessaryForSalvation t`, proibição de mencionar o assunto ou censura ativa. Não será incluído um campo de autorização positiva neste recorte.

`SalvationImpositionLimit C supported N : Prop` fornece uma lei:

`forbidsUnsupported : ∀ t, ¬ supported t → N.forbidsAsNecessary t`.

Essa é uma hipótese normativa fornecida, não uma definição de necessidade salvífica. O predicado `supported` é parâmetro explícito. A lei exige prova de sua negação: o usuário não poderá substituir `¬ supported t` por ausência de citação literal, silêncio do repositório ou resultado negativo de busca.

Nos Artigos, a entrada corresponde a não estar lido **e** não ser passível de prova; na EUB, a não estar revelado **e** não estar estabelecido. Ambas as negações de disjunção podem ser trabalhadas construtivamente, sem pressupor decidibilidade ou terceiro excluído. A primeira alternativa falsa não basta quando a segunda fornece fundamento.

Uma política pode proibir também outros casos por razões não modeladas; por isso a existência de fundamento não demonstra ausência de proibição ou autorização de imposição. O contrato não torna o fundamento condição suficiente de necessidade salvífica.

## 6. Registros dos três documentos

Os registros são estruturas em `Prop`, sem axiomas ou instâncias globais:

| Namespace e registro | Dados fornecidos | Campo de prova |
|---|---|---|
| `TheoLib.Profiles.Anglican.SalvationImposition` | `C`, `G : ArticlesGrounding C`, `N` | `limit : SalvationImpositionLimit C G.supported N` |
| `TheoLib.Profiles.MethodistArticles.SalvationImposition` | `C`, `G : ArticlesGrounding C`, `N` | `limit : SalvationImpositionLimit C G.supported N` |
| `TheoLib.Profiles.Eub.SalvationImposition` | `C`, `G : EubGrounding C`, `N` | `limit : SalvationImpositionLimit C G.supported N` |

Os Artigos compartilham o formato da restrição selecionada, mas permanecem registros com nomes próprios. É possível fornecer fundamentos diferentes para suas aplicações. Compartilhar a lei ou os dados de um teste não demonstra equivalência integral de documentos, interpretações ou tradições.

Não acrescentar, apenas por importar o perfil, a premissa de que todo ensino necessário à salvação é fundamentado. Não incorporar a cláusula sobre artigos de fé, uma autorização positiva ou um perfil de fé e prática completo nos nomes restritos desses registros.

## 7. Imposição efetiva e duas consequências públicas

Uma prática será um predicado separado:

`imposesAsNecessary : C.Teaching → Prop`.

Ele representa apresentar o conteúdo a destinatários como requisito salvífico no contexto considerado. Não informa se o destinatário o aceita, se alguém é salvo, se o conteúdo é verdadeiro ou se o ensinamento é efetivamente necessário.

`ConformsToSalvationImpositionNorm C N imposesAsNecessary` é definida como:

`∀ t, N.forbidsAsNecessary t → ¬ imposesAsNecessary t`.

Não há escopo adicional oculto: a lei cobre todos os candidatos de `C`. Delimitar o domínio de uma aplicação exige documentar o que seus identificadores representam. Não se pretende avaliar automaticamente todas as decisões de uma igreja.

| Teorema genérico implementado | Hipóteses explícitas | Conclusão |
|---|---|---|
| `forbidden_as_necessary_of_no_grounding` | `C`, `supported`, `N`, `hLimit : SalvationImpositionLimit C supported N`, `t`, `hUnsupported : ¬ supported t` | `N.forbidsAsNecessary t` |
| `not_imposed_as_necessary_of_conformity` | As anteriores, `imposesAsNecessary` e `hConforms : ConformsToSalvationImpositionNorm C N imposesAsNecessary` | `¬ imposesAsNecessary t` |

Cada perfil disponibilizará sua hipótese pelo campo `limit`. Os testes aplicarão os dois teoremas aos três registros. Não é necessário duplicar as duas provas lógicas em seis teoremas públicos específicos apenas para trocar o nome do documento.

Proibir não prova que a proibição foi seguida. Uma prática que impõe o conteúdo vedado poderá refutar conformidade, sem refutar a existência da norma. Nenhum dos resultados conclui salvação, verdade, suficiência material ou necessidade salvífica do ensinamento.

## 8. Controles previstos

Os modelos serão sintéticos, com proposições e dados explícitos. Não classificarão um ensinamento religioso real como sem fundamento ou desnecessário à salvação sem revisão documental própria.

| Nº | Controle | Evidência exigida |
|---|---|---|
| 1 | Domínio habitado | Pelo menos dois ensinamentos distintos, um fundamentado e outro comprovadamente sem fundamento no modelo; política que satisfaz a lei e proibição efetiva do segundo |
| 2 | Aplicação documental | Fornecer separadamente os registros anglicano, metodista e EUB; aplicar os dois teoremas genéricos a cada um com suas premissas |
| 3 | Duas vias dos Artigos | Casos com só leitura e só prova; fundamentação satisfeita mesmo sem a outra via. Um modelo com só prova e sem proibição refuta a passagem de ausência de leitura a proibição automática |
| 4 | Duas vias da EUB | Casos com só revelação e só estabelecimento, incluindo o limite análogo de inferir proibição pela ausência de uma única via |
| 5 | Ausência das duas vias | Provar `¬ supported t` usando as duas negações e obter a proibição; não usar busca frustrada como hipótese |
| 6 | Registro incompleto | Predicado técnico de registro vazio, mas fundamento por uma via satisfeito e política sem proibição desse candidato; provar que ausência de registro não fornece ausência de fundamento |
| 7 | Fundamento não basta para impor | Candidato fundamentado e não necessário à salvação, sem imposição na prática; duas políticas compatíveis com a lei podem discordar sobre proibi-lo. Isso não é uma prova de autorização positiva |
| 8 | Norma não é prática | Política com limite provado e prática que impõe um candidato vedado; refutar a conformidade da prática |
| 9 | Conformidade efetiva | Prática conforme e ausência de imposição do candidato comprovadamente sem fundamento |
| 10 | Restrição não é teoria da necessidade | Modelo abstrato com candidato classificado como necessário, mas sem fundamento, mantendo provadas lei e conformidade; demonstrar que a regra normativa isolada não fornece S1 ou negação da necessidade |
| 11 | Restrição não é veracidade | Variar `meaning` ou fornecer candidato de significado falso mantendo a restrição satisfeita; não inferir verdade de fundamento, norma ou conformidade sem ponte adicional |
| 12 | Regra comunitária de outra natureza | Predicado de obrigação organizacional fornecido separadamente, verdadeiro para candidato vedado como requisito salvífico; mostrar que a proibição selecionada não implica proibição ou inexistência de toda regra ordinária |
| 13 | Sem equivalência automática de fundamentos | Sobre os mesmos candidatos, fornecer juízos dos Artigos e da EUB que não coincidam e políticas que satisfaçam cada registro; não atribuir essa diferença técnica como divergência histórica das tradições |
| 14 | Sem seleção global | Importações permitem mencionar os registros, mas não fornecem provas das leis, conformidade ou preenchimento dos fundamentos; verificar assinaturas e ausência de instâncias globais |
| 15 | Auditoria e regressão | Provas e contramodelos completos, auditorias dos dois resultados e dos controles principais, nenhuma ocorrência de `sorry` ou novo axioma; isolamento do núcleo, preservação do legado e dos doze arquivos atuais de testes |

No controle 10, a compatibilidade formal de juízos arbitrários serve para separar a regra de S1. Não afirma que um documento confessional ensine a existência de requisitos salvíficos sem fundamento. Nos controles 7 e 12, não se fará julgamento sobre uma prática eclesial real.

Não se exigirá um algoritmo que decida fundamento ou necessidade. Se houver uma hipótese de completude de registros em trabalho futuro, ela deverá ser explicitada e justificada; este contrato não a fornece.

## 9. Organização implementada

- `TheoLib/Profiles/Salvation.lean`: contexto, dois registros de fundamento, norma, lei genérica, conformidade e dois resultados condicionais. Não depende do legado ou de seleção confessional global.
- `TheoLib/Profiles/Anglican/Salvation.lean`: registro parcial dos Artigos anglicanos VI.
- `TheoLib/Profiles/MethodistArticles/Salvation.lean`: registro parcial dos Artigos metodistas V.
- `TheoLib/Profiles/Eub/Salvation.lean`: registro parcial da Confissão EUB IV.
- `TheoLib/Profiles.lean`: reexportar os novos registros ao lado dos perfis de batismo, sem fornecer provas de nenhum deles.
- `tests/SalvationImposition.lean`: controles e auditorias; atualizar as verificações de entradas públicas e isolamento pertinentes.
- Fichas próprias com fontes, enunciados, hipóteses e limites de cada declaração.

As entradas gerais poderão mencionar os perfis, como já ocorre com batismo, sem que importação equivalha a adesão. `TheoLib.Core` e `TheoLib.Prolegomena` continuarão independentes dos novos perfis. O exemplo de Efésios permanece sob importação explícita. Não há motivo para alterar a demonstração ou migrar os arquivos legados.

Na implementação, executar build com `--wfail`, os treze arquivos de testes e o demonstrador no WSL. Acrescentar o novo teste ao workflow, conservando os filtros de caminhos. O resultado remoto poderá ser visto pelo usuário no VS Code, sem consulta ao GitHub nesta tarefa.

## 10. Decisões e maturidade

| Item | Estado | Justificativa ou limite |
|---|---|---|
| Recorte sobre imposição como necessária à salvação, nos documentos anglicano e metodistas | Aprovado e implementado | Desenvolve o recorte salvífico de S2 sem promover uma regra para as seis famílias |
| Preservar duas vias de fundamento em cada redação | Aprovado e implementado | Ausência de uma via não é ausência de fundamento |
| Separar necessidade, norma e prática | Aprovado e implementado | Evita transformar uma proibição em teoria completa da salvação |
| Lei genérica com registros documentais separados | Aprovado e implementado | Compartilha a lógica sem apagar atribuições ou relações entre fundamentos |
| Apenas duas consequências públicas genéricas | Aprovado e implementado | Cada perfil fornece sua hipótese, evitando duplicação sem novo conteúdo |
| Reexportar registros pelos perfis, sem premissas automáticas | Aprovado e implementado | Segue a organização existente da biblioteca |

**Decisão registrada:** o usuário aprovou o significado restrito de impor/ensinar como necessário, a distinção entre fundamento real representado e registro, as duas vias de cada documento, a independência entre necessidade e proibição e a separação de norma e prática, antes da implementação.

O resultado da validação local executada está nas [fichas dos resultados](limites-imposicao-salvacao-resultados.md#validação), separado da conferência documental das fontes e escolhas interpretativas. A sexta etapa permanece em andamento: este contrato não formaliza a suficiência material integral, a cláusula completa sobre artigos de fé ou as formulações amplas de fé e prática.

[A]: https://www.churchofengland.org/liturgy/book-of-common-prayer/articles-religion
[M]: https://www.umc.org/en/content/articles-of-religion
[E]: https://www.umc.org/en/content/confession-of-faith
