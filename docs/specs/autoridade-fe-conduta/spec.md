# Contrato aprovado: autoridade sobre juízos de fé e conduta

Data: 12 de dezembro de 2026.

**Estado em 12/12/2026:** contrato aprovado pelo usuário após a aprovação documental da [formulação normativa, das seis pontes e dos usos complementares](../../perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md). Controles implementados e validados no WSL; resultados efetivos nas [fichas](../../prolegomenos/autoridade-fe-conduta-resultados.md). A completude material ampla permanece em investigação. Sem consulta ao GitHub.

## 1. Formulação recebida e limite operacional

> As Escrituras do Antigo e do Novo Testamento constituem norma para avaliar a fé e a conduta cristãs.

O primeiro recorte operacional avalia **juízos sobre a conduta**: por exemplo, o ensinamento de que se deve agir de certo modo e a negação desse dever. Não representa ainda uma teoria de avaliação de cada ação individual, suas circunstâncias, intenções, responsabilidade ou permissibilidade.

A força normativa a formalizar é o dever de acolher um ensinamento ou não endossar sua negação, quando esses vínculos com uma afirmação escriturística forem fornecidos. Conformidade da posição avaliadora é hipótese separada. Cumprimento efetivo de um dever de conduta é outro dado; não resulta do simples acolhimento do ensinamento.

O recorte não afirma que todo dever esteja expresso no modelo, que todo assunto possua uma decisão disponível ou que as seis famílias coincidam na aplicação de uma passagem concreta. Não amplia S1 nem institui suficiência material para fé/vida.

## 2. Fundamentação e escolha de reutilização

A consolidação registra as seis pontes e as evidências reaproveitadas da revisão. O uso adicional de Epítome VI §§1–4 e 7 sustenta a dimensão prática luterana, sem admissão de todas as teses do artigo. A aprovação documental inclui os usos anglicano e metodista delimitados; não converte homilia e orientação teológica em artigos confessionais equivalentes.

Reutilizar integralmente [Authority.lean](../../../TheoLib/Prolegomena/Authority.lean):

- `TeachingContext S`: candidatos, significado, escopo e vínculos de expressão/negação.
- `TeachingNorm T`: exigência ou proibição de endosso.
- `ScriptureNormativeAuthority S T N`: lei normativa fornecida.
- `ConformsToTeachingNorm T N endorses`: conformidade da posição efetiva.
- Os quatro resultados públicos existentes sobre exigência/proibição e endosso sob conformidade.

A API não restringe os candidatos a proposições sem conteúdo prático. Um juízo de dever pode ser um `Teaching`, sem se identificar com a ação que ele prescreve. O [exemplo de Efésios 4:25](../../../TheoLib/Examples/Ephesians425.lean) já representa essa distinção em um caso interpretativo aprovado; sua API e interpretação serão preservadas.

Não criar novo registro de autoridade ou quatro wrappers com outro nome para os mesmos resultados. A contribuição técnica aprovada é um conjunto específico de controles, com fichas de aplicação e delimitação documental do domínio, usando os resultados existentes.

## 3. Dados do modelo de controle

Arquivo `tests/FaithConductAuthority.lean`, importando diretamente `TheoLib.Prolegomena.Authority`, em namespace próprio de testes. Modelos são sintéticos; não substituem interpretação de uma passagem real.

Fornecer separadamente:

| Dado | Papel |
|---|---|
| Duas afirmações escriturísticas sintéticas | Uma sobre fé, outra sobre dever de conduta; atribuição é dado do modelo |
| Candidatos de ensinamento | Expressão e negação de cada afirmação, candidato com o mesmo significado mas sem vínculo registrado e candidato fora do escopo |
| Classificações de fé e de juízo de conduta | Delimitam o domínio da aplicação; não são novas categorias confessionais universais |
| `inScope` | Recebe inclusão explícita dos candidatos selecionados; não preenche casos ausentes |
| Significados | Uma proposição de fé e uma proposição de dever; veracidade não é fornecida pelo nome do candidato |
| Norma e lei de autoridade | Dados/premissa próprios, distintos de escopo, atribuição e vínculos |
| Posição de endosso e conformidade | Representam resposta ao ensinamento, sem produzir seu significado ou comportamento |
| Comportamento efetivo | Proposição independente da proposição de dever e do endosso; pode faltar mesmo sob acolhimento normativamente conforme |

As classificações não precisam ser disjuntas ou exaustivas em todos os modelos: um juízo pode ter relevância de fé e conduta. Nenhuma enumeração de controle será apresentada como catálogo completo dos deveres cristãos.

## 4. Aplicações dos resultados existentes

| Aplicação | Hipóteses | Conclusão e limite |
|---|---|---|
| Expressão de fé | Autoridade, atribuição, escopo e vínculo de expressão | Exigência de endosso; não significado verdadeiro sem hipótese pertinente |
| Negação de fé | Autoridade, atribuição, escopo e vínculo de negação | Proibição de endosso; não censura ativa ou sanção |
| Expressão de dever | Mesmas hipóteses normativas para o candidato sobre conduta | Exigência de endossar o juízo de dever; não ocorrência da ação prescrita |
| Negação do dever | Mesmas hipóteses normativas para sua negação | Proibição de endossar a negação; não obediência automática |
| Posição conforme | Hipóteses anteriores e conformidade | Endosso da expressão e não endosso da negação em ambos os domínios |

O papel das categorias é justificar a instância de escopo, não produzir autoridade. Nenhuma das quatro conclusões normativas depende de acrescentar A, B ou uma hipótese de suficiência. Atribuição, vínculo interpretativo, fidelidade semântica e verdade continuam conceitos separados.

## 5. Controles exigidos

| Grupo | Aceite |
|---|---|
| Aplicação positiva | Modelo não vazio, com expressão e negação para fé e dever; aplicar os quatro resultados públicos a ambos os domínios, incluindo as duas consequências sob conformidade |
| Autoridade não automática | Mesmos candidatos e vínculos com norma sem exigência/proibição podem refutar a lei; classificação de domínio não fornece a premissa normativa |
| Conformidade indispensável | Lei pode valer com posição que endossa a negação ou não acolhe a expressão; refutar conformidade |
| Prática distinta | Lei e endosso conforme do dever coexistem com ação não cumprida; não há conclusão de cumprimento a partir dessas premissas |
| Veracidade distinta | Lei normativa e posição conforme podem coexistir com significado não satisfeito; não se inferem verdade da proposição de fé ou validade do dever apenas da norma |
| Proveniência | Igualdade/equivalência de significado não fornece vínculo interpretativo. Candidato com mesmo significado, sem vínculo, pode ficar sem exigência |
| Hipóteses indispensáveis | Contramodelos isolados para ausência de atribuição, ausência de escopo e ausência de vínculo; em cada caso, fornecer os outros componentes e a lei |
| Escopo não universal | Candidato fora do escopo não recebe decisão automática; não provar completude ou exclusão de todas as circunstâncias |
| Classificações | Exibir sobreposição possível de fé/conduta e domínio que não cobre todos os candidatos; não exigir partição para aplicar a API |
| Coerência não implícita | Se expressão e negação forem indevidamente ligadas ao mesmo candidato, a lei pode exigir e proibir seu endosso; não construir conformidade sem hipótese de consistência |
| Vacuidade | Contexto vazio ou ausência de atribuição pode satisfazer a lei sem fornecer candidato, decisão ou entendimento; conservar aplicação não vazia |
| Compatibilidade | Preservar C1, S1, todos os perfis, os dois exemplos, entradas públicas e fronteiras do import direto; receber contextos genéricos com universos independentes |

Auditar os quatro resultados existentes e todas as declarações novas de controle com asserções de ausência de axiomas. Não usar axiomas teológicos globais, `sorry` ou `admit`.

## 6. Entrega e validação aprovadas

- Novo arquivo de testes e fichas de aplicação em `docs/prolegomenos/autoridade-fe-conduta-resultados.md`, relacionando fontes, domínio, hipóteses e limites.
- Incluir explicitamente o teste no workflow mantendo filtros. Não há novo módulo público ou mudança de assinatura para exportar.
- Rodar no WSL o novo arquivo primeiro, o build `lake build --wfail TheoLib theolib`, os 23 testes atuais e a demonstração, com avisos tratados como erros. A suíte aprovada contém 24 arquivos após inclusão deste recorte.
- Como a API já existe, o controle inicial não deve esperar falha de declaração ausente. Verificar os contramodelos e auditar a reutilização; não inventar uma fase de falha artificial.
- Conferir referências alteradas e registrar somente a validação realmente executada. Commit e push dependem de solicitação própria; não consultar o GitHub.

A execução dessa suíte validará as consequências condicionais e a preservação da API. Não provará a interpretação documental ou a autoridade real de uma modelagem qualquer. Aplicação futura a outro texto ou avaliação de ações individuais exigirá recorte próprio.

## 7. Estado para continuidade

O [plano de implementação](../../implementation_plan.md) registra a sequência aprovada. A aprovação do contrato foi recebida em resposta própria em 12/12/2026. Os resultados e a validação efetiva são registrados nas [fichas](../../prolegomenos/autoridade-fe-conduta-resultados.md); a sexta etapa permanece em andamento.
