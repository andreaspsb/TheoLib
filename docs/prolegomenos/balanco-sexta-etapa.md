# Sexta etapa: conteúdo compartilhado, perfis e investigação

Revisão em 11 de dezembro de 2026, por inspeção do código, dos contratos e das fichas locais. O GitHub não foi consultado. Esta revisão não altera contratos aprovados nem acrescenta premissas teológicas.

## Como ler as classificações

Há dois eixos independentes: o **escopo confessional** de uma formulação e o **estado de sua formalização**. Uma tese pode ter apoio documental e ainda não ter contrato formal; um perfil pode estar implementado e continuar sem classificação comum. Uma pendência de comparação não invalida uma implementação parcial já aprovada.

- **Vocabulário reutilizável:** tipos, relações e formas de leis disponíveis para formular posições. Sua reutilização não afirma concordância doutrinária.
- **Formulação comum aprovada:** exige o [critério das seis famílias](../fundamentos/fundamentos.md#o-que-significa-base-comum), com apoio positivo, significado compatível e nenhuma divergência relevante não resolvida. A tradução operacional também exige contrato próprio.
- **Perfil documental implementado:** representa o recorte aprovado de um documento identificado. Não significa que a formulação seja exclusiva desse documento ou que as outras famílias a rejeitem.
- **Em investigação:** falta justificar o alcance, a interpretação, a comparação ou a tradução formal. Silêncio e ausência de implementação não contam como discordância.
- **Exemplo interpretativo:** aplica estruturas a uma passagem e interpretação delimitadas; não é uma nova classificação confessional.

Em todos os casos, os teoremas são consequências das premissas fornecidas. Compilação e controles não provam que essas premissas são verdadeiras, representam todo o conteúdo da Bíblia ou são compartilhadas pelas seis famílias.

## O que foi formalizado nesta etapa

| Recorte | Implementação e resultados | Escopo atual | O que permanece aberto |
|---|---|---|---|
| Autoridade normativa de C1 | [Authority.lean](../../TheoLib/Prolegomena/Authority.lean): contextos de ensino, norma, vínculos interpretativos, conformidade e quatro consequências condicionais; [fichas](autoridade-normativa-resultados.md) | C1 é uma formulação documental comum aprovada. Seu [recorte operacional](contrato-autoridade-normativa.md) foi aprovado separadamente; as leis são hipóteses explícitas por modelo | Extensões de C1 exigem justificativa própria. O recorte não estabelece veracidade, suficiência, cânon ou conformidade efetiva de uma comunidade |
| Efésios 4:25 | [Ephesians425.lean](../../TheoLib/Examples/Ephesians425.lean): quatro aplicações condicionais de C1, com dever, endosso e prática distintos; [fichas](../exemplos/efesios-4-25-resultados.md) | Exemplo interpretativo comunitário na NAA, sob importação explícita | Não formaliza toda a ética do discurso nem demonstra consenso confessional sobre cada escolha interpretativa |
| Limites à imposição como necessário à salvação | [Salvation.lean](../../TheoLib/Profiles/Salvation.lean) e registros nos perfis anglicano, dos Artigos metodistas e EUB: dois teoremas genéricos; [fichas](../perfis/escritura/limites-imposicao-salvacao-resultados.md) | Recortes dos Artigos anglicanos VI, metodistas V e Confissão EUB IV. As vias de fundamento dos Artigos e da EUB permanecem distintas | Correspondências conferidas nas seis famílias; falta justificar uma lei comum de domínio e fundamento. A cláusula sobre artigos de fé não foi implementada; fundamento não fornece autorização positiva para impor |
| S1: suficiência do conteúdo necessário à salvação | `SalvationContentSufficiency` e três teoremas em [Prolegomena/Sufficiency.lean](../../TheoLib/Prolegomena/Sufficiency.lean); API anterior dos dois perfis dos Artigos preservada; [fichas compartilhadas](suficiencia-compartilhada-resultados.md) | S1 mínima e pontes aprovadas como compartilhadas em 11/12/2026; dois perfis dos Artigos implementados. Suficiência continua independente de imposição | API compartilhada implementada e validada sob o contrato aprovado; EUB continua sem registro positivo específico. A aprovação comum não equipara vias de fundamento; suficiência ampla é outro recorte |
| Clareza quanto ao necessário à salvação | [Prolegomena/Clarity.lean](../../TheoLib/Prolegomena/Clarity.lean): modelo e lei mínima com dois resultados; [ponte com Westminster](../../TheoLib/Profiles/Comparison/ScriptureClarity.lean); [fichas](clareza-compartilhada-resultados.md) | CL mínima, fontes, pontes e contrato aprovados; API comum e adaptador validados, com perfil Westminster preservado | Premissas por modelo e existência explícita de leitor na ponte; a lei mínima não fornece aquisição atual, possibilidade para todo leitor ou o perfil completo |

Os controles locais desses recortes constam de `tests/ScriptureAuthority.lean`, `tests/Ephesians425.lean`, `tests/SalvationImposition.lean`, `tests/SalvationSufficiency.lean` e `tests/ScriptureClarity.lean`. As fichas registram as validações efetivamente realizadas. A implementação posterior de S1 compartilhada passou no WSL: 93 tarefas, dezesseis arquivos de testes e demonstração; os vinte e um controles novos e as vinte e quatro auditorias passaram. O GitHub não foi consultado.

## O que é compartilhado hoje

**Na infraestrutura:** os modelos e contextos permitem reutilizar vocabulário e teoremas genéricos. Por exemplo, os dois perfis dos Artigos usam a mesma forma de suficiência. Isso não fornece automaticamente uma premissa de suficiência para qualquer outro perfil.

**Na classificação doutrinária desta etapa:** C1 tem aprovação comum e tradução operacional delimitada. Em 11/12/2026, o usuário aprovou também S1 mínima e as pontes da [consolidação](../perfis/escritura/consolidacao-suficiencia-seis-familias.md) como compartilhadas. S1 tem aprovação documental e [contrato formal aprovado](../specs/suficiencia-compartilhada/spec.md), agora implementado e validado sob premissas explícitas. Isso não fornece uma prova de suficiência para todo modelo. CL mínima também foi aprovada documentalmente como compartilhada, com as pontes e seis complementos da [consolidação de clareza](../perfis/escritura/consolidacao-clareza-seis-familias.md). Seu [contrato formal](../specs/clareza-compartilhada/spec.md) foi aprovado, implementado e validado em Prolegômenos; as [fichas](clareza-compartilhada-resultados.md) registram a ponte e os controles. O perfil Westminster permanece distinto. C2–C5 foram aprovadas documentalmente nos fundamentos; sua implementação não decorre dos recortes de Escritura aqui listados.

**Entre documentos selecionados:** os Artigos anglicanos e metodistas possuem recortes formalizados próximos, e a EUB participa do recorte de imposição com fundamento próprio. São convergências delimitadas entre documentos. Três registros não equivalem a três das seis famílias: os Artigos metodistas e a EUB pertencem ao conjunto documental wesleyano/metodista.

**Comunicação divina mínima:** o usuário aprovou a formulação e as seis pontes da [consolidação](consolidacao-comunicacao-divina-seis-familias.md), com seus usos complementares, como compartilhadas. O [contrato formal](../specs/comunicacao-divina-compartilhada/spec.md) recebeu aprovação própria e foi implementado em Prolegômenos; as [fichas](comunicacao-divina-compartilhada-resultados.md) registram a quantificação, os controles e a validação.

O piloto de atribuição divina e veracidade pertence à quarta etapa e é reutilizável nesta. Suas premissas A e B continuam disponíveis para uso condicional, com classificação confessional em investigação; não foram promovidas a C1 por esta revisão.

## Investigação comparativa que ainda falta

| Tema | Ponto de partida disponível | Trabalho antes de ampliar o escopo |
|---|---|---|
| S1 — conteúdo necessário à salvação | [Consolidação das seis famílias](../perfis/escritura/consolidacao-suficiencia-seis-familias.md), dois perfis implementados e EUB em cotejo | S1 mínima, pontes e contrato aprovados; API comum e controles validados. Novas vias documentais devem justificar suas inclusões, sem presumir equivalência |
| Limites à imposição | Três perfis implementados e correspondências documentais conferidas nas seis famílias na consolidação | Justificar domínio e relações de fundamento antes de propor uma lei comum; distinguir necessidade salvífica, artigos de fé, tradições, consciência e legalismo |
| Clareza | [Consolidação das seis famílias](../perfis/escritura/consolidacao-clareza-seis-familias.md), primeiro perfil parcial de Westminster e correspondência documental de 1689 I.7 | CL mínima, pontes e seis complementos aprovados documentalmente; quantificação e API do contrato próprio também aprovadas, implementadas e validadas. A ponte exige existência de leitor elegível e a lei mínima não fornece aquisição atual |
| Suficiência ampla de fé e prática | Formulações documentais examinadas na revisão de suficiência | Delimitar domínio e consequências; não identificar automaticamente essa formulação com S1 ou com restrições à imposição |
| Cânon e estatuto dos livros | [Revisão das seis famílias](../perfis/escritura/revisao-canon-estatuto-livros.md) e [contrato comparativo aprovado](../specs/canon-usos-comparados/spec.md), após aprovação do encaminhamento pelo usuário | Contrato de reconhecimento, autoridade e leitura aprovado, implementado e validado em perfis parciais e comparação; ver [fichas](../perfis/escritura/canon-usos-resultados.md). Catálogo comum completo e normalização por unidade continuam em investigação |
| Inspiração assertiva e atribuição divina | [Revisão documental](revisao-inspiracao-atribuicao-divina.md) e [consolidação das seis famílias](consolidacao-comunicacao-divina-seis-familias.md), a partir de A | CD mínima, seis pontes e usos complementares aprovados como compartilhados; [contrato formal](../specs/comunicacao-divina-compartilhada/spec.md), com testemunhas por ensino e quatro resultados, aprovado e implementado. [Fichas e controles](comunicacao-divina-compartilhada-resultados.md). A universal continua condicional; B permanece separada |
| Veracidade e ensino salvífico | Premissa B condicional; [revisão](revisao-veracidade-ensino-salvacao.md) e [consolidação das seis famílias](consolidacao-verdade-ensino-salvacao-seis-familias.md) autorizadas e concluídas | Formulação mínima, seis pontes e usos complementares aprovados como compartilhados; [contrato formal aprovado](../specs/verdade-ensino-salvacao-compartilhada/spec.md) implementado com testemunha verdadeira e fidelidade interpretativa separada; [resultados](verdade-ensino-salvacao-resultados.md). B universal permanece em investigação |
| Inerrância e infalibilidade amplas | Sentidos e qualificações cotejados na revisão de veracidade | Conservar os alcances documentais e completar comparação própria; não equiparar termos ou estender automaticamente a candidata mínima |

Uma fonte inicial sem a mesma redação não prova que a família não possua a doutrina. Quando necessário, uma ampliação identificada do corpus poderá ser proposta e revisada; não se presume que o documento inicial seja exaustivo.

## Como continuar e encerrar um recorte

1. Partir de uma pergunta comparativa e registrar a cobertura das seis famílias, com fontes, localizadores e lacunas. A comparação mínima de suficiência e suas pontes já foram aprovadas: seu contrato formal também foi aprovado e implementado, com validação nas fichas. Clareza teve formulação mínima, pontes e seis complementos aprovados documentalmente; o contrato formal também foi aprovado, implementado e validado, com fichas próprias; um perfil isolado não substitui essa comparação.
2. Identificar a eventual formulação compartilhada e as condições ou diferenças próprias dos documentos. Se o apoio comum ainda for insuficiente, registrar a investigação sem forçar consenso.
3. Propor o próximo contrato com seu alcance explícito. Um primeiro perfil pode testar a modelagem, mas não substitui a comparação nem encerra o tema nas outras famílias.
4. Após aprovação, implementar o recorte com premissas separadas, controles e fichas. Atualizar tanto a situação formal quanto a confessional.
5. Encerrar somente o recorte selecionado quando contrato, fontes, provas aplicáveis e limites estiverem registrados. Pendências podem ser adiadas explicitamente; não passam a conclusões por omissão.

A etapa continua em andamento. Seu alcance inclui os demais temas selecionados no plano, além de Escritura. Não exige reconstruir placeholders do legado nem resolver toda questão teológica para concluir um recorte delimitado.
