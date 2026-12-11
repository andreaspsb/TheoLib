# Suficiência mínima compartilhada: resultados e controles

Data: 11 de dezembro de 2026.

**Estado:** contrato aprovado, implementado e validado localmente em 11/12/2026. O usuário aprovou a formulação documental, as pontes interpretativas e o [contrato formal](../specs/suficiencia-compartilhada/spec.md). A classificação compartilhada segue a [consolidação das seis famílias](../perfis/escritura/consolidacao-suficiencia-seis-familias.md); ela não fornece automaticamente uma premissa a cada modelo. O GitHub não foi consultado.

## D1 — Contexto de ensino salvífico

**Declaração:** `TheoLib.Prolegomena.SalvationTeachingContext`, em [Sufficiency.lean](../../TheoLib/Prolegomena/Sufficiency.lean).

**Conteúdo:** fornece um tipo de ensinamentos candidatos, seu significado proposicional e o juízo de necessidade salvífica. É a definição anteriormente localizada em `Profiles.Salvation`, agora canônica em Prolegômenos.

**Fonte e interpretação:** domínio didático da formulação compartilhada aprovada — as Escrituras fornecem o conteúdo de ensino necessário à salvação. As fontes e pontes de cada família estão na consolidação. O modelo não cataloga automaticamente doutrinas reais ou todas as condições da vida de uma pessoa.

**Premissas e limites:** significado, necessidade e fundamento continuam distintos. A existência de ensinamentos necessários e a completude factual do domínio não são campos provados pela estrutura.

## H1 — Premissa de suficiência do conteúdo

**Declaração:** `TheoLib.Prolegomena.SalvationContentSufficiency C supported`, registro em `Prop`.

**Conteúdo:** `supportsNecessary` fornece `∀ t, C.necessaryForSalvation t → supported t`.

**Fonte e interpretação:** tradução formal aprovada de S1 mínima, reutilizando a lei genérica anteriormente empregada nos perfis dos Artigos. `supported` deve representar fundamento escriturístico no contexto documentado; a escolha de um predicado arbitrário não autentica essa referência.

**Premissas e limites:** o registro é fornecido explicitamente. Não é axioma global, instância padrão ou prova da suficiência da Bíblia real a partir de pressupostos neutros. Não estabelece verdade sem ponte própria, necessidade a partir de fundamento, imposição, clareza, recepção ou eficácia salvífica.

## T1 — Fundamento do ensinamento necessário

**Declaração:** `TheoLib.Prolegomena.supported_of_necessary_for_salvation`.

**Enunciado:** dados contexto, predicado de fundamento, premissa de suficiência, candidato e prova de necessidade, obter fundamento para esse candidato.

**Prova:** aplicação de `supportsNecessary`. Todas as premissas são argumentos explícitos.

**Limite:** não reconhece quais ensinamentos são necessários nem documenta sua interpretação. Não cria necessidade a partir de uma consulta ao texto.

## T2 — Ausência de fundamento exclui necessidade

**Declaração:** `TheoLib.Prolegomena.not_necessary_for_salvation_of_unsupported`.

**Enunciado:** dados suficiência e uma prova de ausência de fundamento de um candidato, refutar sua necessidade salvífica.

**Prova:** uma suposta necessidade forneceria fundamento por H1, contradizendo a ausência fornecida.

**Limite:** ausência de resultado em busca ou de registro no modelo não é uma prova de ausência de fundamento. O resultado não afirma falsidade, irrelevância ou proibição geral de ensinar o conteúdo.

## T3 — Transporte por inclusão de fundamentos

**Declaração:** `TheoLib.Prolegomena.salvation_sufficiency_of_grounding_inclusion`.

**Enunciado:** dadas suficiência para `specific` e inclusão explícita `∀ t, specific t → shared t`, obter suficiência para `shared` no mesmo contexto.

**Prova:** para cada necessário, aplicar a lei de origem e depois a inclusão. Os dois predicados e as duas premissas são fornecidos separadamente.

**Fonte e interpretação:** mecanismo lógico do contrato aprovado para relacionar uma via documental ao fundamento adotado pela aplicação, sem equiparar leitura, prova, dedução, revelação e estabelecimento.

**Limite:** não estabelece inclusão inversa, equivalência dos fundamentos, identidade entre documentos ou suficiência no sentido inverso. A inclusão deve ter justificação interpretativa externa ao mero tipo da função Lean.

## Compatibilidade e imports

`TheoLib.Prolegomena` passa a exportar a API canônica sem importar perfis. `TheoLib.Profiles.Salvation` importa o novo módulo e mantém abreviações para os dois tipos, os construtores e as projeções documentadas, além de wrappers dos dois teoremas antigos. Não há cópias independentes das estruturas nem conversões de dados.

Os registros anglicano e metodista continuam aceitando sua premissa original, agora sobre o tipo canônico. Imposição e clareza mantêm o mesmo significado. Não foi criado um registro positivo EUB nem seis registros idênticos para reproduzir a matriz de fontes.

## Controles e verificação

[SharedSalvationSufficiency.lean](../../tests/SharedSalvationSufficiency.lean) contém quinze controles: domínio com dois necessários distintos; aplicações a ambos; exclusão de necessidade; inclusão e transporte; fundamento adicional sem necessidade; ausência de equivalência; ausência de verdade automática; refutação de suficiência em outro modelo; suficiência mais ampla; falha do transporte inverso; vacuidade identificada; ausência de compreensão automática. São modelos sintéticos, não classificações de doutrinas reais.

O arquivo audita os quinze controles e os três teoremas canônicos e impede imports implícitos dos perfis. [SalvationSufficiency.lean](../../tests/SalvationSufficiency.lean) acrescenta seis controles e auditorias de compatibilidade: construtores, projeções, uso da lei canônica por um perfil e transporte a partir de outro. Seus contramodelos anteriores continuam verificando a independência entre suficiência e imposição, verdade, prática e busca documental. Os testes de imports públicos verificam a nova API pelas duas entradas existentes.

**Totais novos:** vinte e um controles com vinte e quatro auditorias de ausência de axiomas. A CI inclui o novo arquivo de teste e conserva os filtros de caminhos. As separações de clareza e dos demais módulos são verificadas também pela suíte existente.

**Validação no WSL:** `lake build --wfail TheoLib theolib` concluiu 93 tarefas; os dezesseis arquivos de testes passaram com `-DwarningAsError=true`; a demonstração executou corretamente. Os vinte e um controles novos e as vinte e quatro auditorias passaram, todas sem dependência de axiomas. O teste inicial confirmou a ausência da API comum antes da implementação. Não há `sorry`, `admit`, axiomas teológicos novos ou instâncias padrão nos módulos alterados. Não houve consulta ao GitHub, commit ou push.
