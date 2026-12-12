# Sexta etapa: revisão de Escritura e fundamentos

Data do inventário inicial: 10 de dezembro de 2026. Revisão de acompanhamento: 11 de dezembro de 2026.

**Estado:** inventário inicial concluído, seguido das implementações de C1, do exemplo de Efésios 4:25, dos limites à imposição salvífica, de S1 nos dois perfis dos Artigos, do perfil parcial de clareza de Westminster da [API compartilhada de S1](suficiencia-compartilhada-resultados.md) e da [clareza mínima compartilhada com ponte de Westminster](clareza-compartilhada-resultados.md) em Prolegômenos. O [balanço da sexta etapa](balanco-sexta-etapa.md) distingue o conteúdo compartilhado, os perfis e as investigações restantes. A etapa permanece em andamento; as seções históricas abaixo registram a sequência dos incrementos.

**Atualização em 12/12/2026:** o limite mínimo à imposição de exigências religiosas meramente humanas foi aprovado como compartilhado, com pontes e complemento documental delimitados. O [contrato](../specs/limites-imposicao-compartilhados/spec.md) recebeu aprovação explícita; a implementação e validação constam das [fichas](limites-imposicao-compartilhados-resultados.md). A lei ampla continua nos perfis; as classificações históricas abaixo não substituem esse estado.

**Fechamento do primeiro ciclo aprovado em 12/12/2026:** após os perfis BFM/AG, o usuário acolheu as entregas e os adiamentos explícitos do [balanço](balanco-sexta-etapa.md#encerramento-do-primeiro-ciclo-de-escritura-e-fundamentos). O primeiro ciclo delimitado está encerrado; as pendências conservam seus limites e condições de retomada. A transição autorizada produziu o [inventário de atributos divinos](../teologia-propria/inventario-atributos-divinos.md). A sexta etapa continua em andamento.

## Finalidade da revisão

Identificar quais necessidades teológicas já são atendidas pela biblioteca atual e quais ainda merecem desenvolvimento. O legado serve como inventário histórico das intenções anteriores; seu conteúdo não obriga a manter nomes, repetir formulações ou corrigir o arquivo histórico.

O desenvolvimento ocorrerá nos módulos atuais, apoiado no núcleo e nos perfis documentais. `TheoLib.Legacy` continua separado e pode conservar os placeholders como parte desse histórico. Uma eventual remoção do legado será uma decisão própria, não um requisito para desenvolver Escritura e fundamentos.

Foram examinados os dois arquivos de [Prolegômenos legados](../../TheoLib/Legacy/Prolegomena/Scripture.lean), os [tipos antigos](../../TheoLib/Legacy/Prolegomena/Types.lean), os módulos atuais de [ontologia](../../TheoLib/Core/Ontology.lean), [tempo](../../TheoLib/Core/Temporal.lean), [afirmações interpretadas](../../TheoLib/Core/Scripture.lean) e [Prolegômenos](../../TheoLib/Prolegomena/Scripture.lean). A interpretação do conteúdo atual segue as [fichas do piloto](prolegomenos-resultados.md) e os [limites aprovados de C1](../fundamentos/revisao-nucleo-comum.md#c1--autoridade-das-escrituras).

## 1. O que a estrutura atual já atende

| Item histórico em `TheoLib.Legacy.Prolegomena.Types` | Situação na biblioteca atual | Encaminhamento |
|---|---|---|
| `God : Type`, descrito como natureza divina | `Ontology` distingue pessoas, naturezas, classificações e relações. O núcleo não demonstra, por isso só, existência ou unicidade de Deus | Não restaurar o tipo antigo como solução. A ontologia e os atributos de Deus pertencem às respectivas revisões posteriores |
| `Person`, estrutura vazia | `O.Person` é fornecido pelo modelo; os controles representam indivíduos distintos | Necessidade estrutural atendida. Imago Dei e uma antropologia completa não decorrem desse domínio |
| `Time`, estrutura vazia | `TemporalModel` fornece momentos e existência temporal; `StateModel` permite estados variáveis | Necessidade estrutural atendida. Não equivale a formalizar eternidade ou imutabilidade divinas |
| `ScriptureAffirms : Prop → Prop` | `ScriptureModel` separa identificadores, significado formal e atribuição à Escritura | Vocabulário atendido. A escolha e justificação de interpretações de passagens reais continuam sendo trabalho documental e de aplicação |
| `TheologicallyTrue p := ScriptureAffirms p` | Significado e atribuição permanecem distintos; a passagem de uma afirmação a seu significado exige hipótese explícita | A antiga identificação foi abandonada. Restaurar esse sinônimo não é uma pendência teológica |

A biblioteca atual oferece a linguagem e os mecanismos para formular posições teológicas. Esses recursos não representam, isoladamente, a formalização completa das doutrinas mencionadas nos comentários antigos.

## 2. Revisão das sete declarações de Escritura no legado

| Declaração histórica | O que seu enunciado efetivamente expressa | O que já existe ou ainda falta |
|---|---|---|
| `scripture_is_word_of_god : True` | Um placeholder que não representa autoria, texto ou revelação | O piloto trata autoria em sentido assertivo por uma premissa explícita. Uma doutrina mais ampla de inspiração, composição ou transmissão não está formalizada |
| `god_cannot_lie : ∀ p, ScriptureAffirms p → p` | Assume diretamente a passagem de afirmação escriturística para verdade; não distingue os dois passos que seu nome sugere | O piloto separa `ScripturalAffirmationsAreDivine` e `DivineTruthfulness` e deriva `ScriptureTruthfulness`. Essa necessidade de raciocínio condicional está atendida; uma teoria completa do atributo divino não foi demonstrada |
| `scripture_authority : ∀ p, ScriptureAffirms p → TheologicallyTrue p` | Pela definição antiga, equivale a passar de uma proposição a ela mesma | O primeiro recorte normativo de C1 está implementado em `Prolegomena.Authority`, com vínculos, escopo e conformidade explícitos. O piloto de veracidade permanece distinto |
| `scripture_sufficiency` | Seu enunciado termina em `True`; não representa o que é necessário à salvação ou à fé e prática | S1 foi aprovada como compartilhada e sua lei foi disponibilizada condicionalmente em Prolegômenos, preservando a API dos perfis anglicano e metodista. Imposição e suficiência ampla são questões distintas; não se restaura o placeholder antigo |
| `scripture_consistency` | Assume a ausência de afirmações contraditórias, como axioma global no contexto antigo | O piloto já deriva que interpretações formalmente incompatíveis não podem ser ambas afirmadas sob A e B. A necessidade condicional está atendida; não se transporta o axioma antigo nem se alega consistência global da Bíblia real |
| `scripture_affirmed_is_true` | Aplica a ponte que já havia sido assumida | `TheoLib.affirmed_claim_holds` e `TheoLib.Prolegomena.scriptural_claim_holds` oferecem aplicações condicionais com hipóteses documentadas. Não é necessário restaurar o nome antigo |
| `scripture_affirmed_conjunction` | Reúne duas consequências da mesma hipótese de veracidade | A composição lógica está disponível: duas aplicações dos resultados atuais e o construtor de conjunção. Não há um resultado público específico com o mesmo nome; acrescentá-lo só se houver um uso que o justifique |

O último item é uma eventual conveniência de API, não uma nova doutrina a fundamentar. Nomes antigos não serão usados como lista obrigatória de funções a recriar.

## 3. Conteúdo anunciado apenas nos comentários

- **Clareza/perspicuidade:** `scripture_clarity` aparece na apresentação de `Legacy.Prolegomena.Scripture`, mas não há uma declaração desse nome no arquivo. Na biblioteca atual, o [contrato parcial de Westminster I.7](../perfis/escritura/contrato-clareza-westminster.md) já foi aprovado e implementado com leitores, exposições, condições e situações possíveis. A comparação entre famílias continua aberta; esse perfil não demonstra exclusividade de Westminster.
- **Cânon de 66 livros:** é anunciado no comentário do módulo antigo; esse arquivo não define livros ou uma prova de cardinalidade do cânon. `S.Claim` também não fixa um catálogo de livros. A formulação de C1 aprovada não resolve automaticamente todos os estatutos de livros e usos litúrgicos.

Esses anúncios não contam como formalizações anteriores que devam ser migradas. O primeiro passo é decidir seu alcance e utilidade para os módulos atuais.

## 4. Pendências de desenvolvimento

| Tema | Situação atual | Trabalho necessário antes de alegar sua formalização |
|---|---|---|
| Autoridade normativa — C1 | [Recorte operacional aprovado e implementado](contrato-autoridade-normativa.md), com quatro teoremas condicionais e quinze controles | Primeiro recorte validado localmente; aplicações a fontes reais e extensões exigem documentação própria. Veracidade e suficiência permanecem distintas |
| Aplicação a uma passagem real | [Recorte de Efésios 4:25 aprovado e implementado](../exemplos/contrato-efesios-4-25.md), com quatro consequências condicionais e dezoito controles | Primeiro exemplo validado localmente; fonte, escolhas interpretativas e limites nas [fichas](../exemplos/efesios-4-25-resultados.md). Outras passagens e ampliações exigem revisão própria |
| Inspiração e atribuição divina | Ponte A condicional; [revisão](revisao-inspiracao-atribuicao-divina.md) e [consolidação das seis famílias](consolidacao-comunicacao-divina-seis-familias.md) concluídas | CD mínima, seis pontes e usos complementares aprovados como compartilhados; [contrato formal](../specs/comunicacao-divina-compartilhada/spec.md) aprovado e implementado em Prolegômenos, com [fichas](comunicacao-divina-compartilhada-resultados.md). Não equiparar esse recorte a A universal. B, composição e transmissão mais amplas permanecem distintas |
| Suficiência | [Revisão documental](../perfis/escritura/revisao-suficiencia-escrituras.md), [imposição salvífica em três perfis](../perfis/escritura/contrato-limites-imposicao-salvacao.md) e [S1 nos dois perfis dos Artigos](../perfis/escritura/contrato-suficiencia-conteudo-salvacao.md) implementadas e validadas localmente | S1 mínima e pontes aprovadas como compartilhadas e implementadas em Prolegômenos; ver [fichas](suficiencia-compartilhada-resultados.md). EUB sem registro positivo específico; cláusula sobre artigos de fé permanece pendente. A [suficiência material para fé e vida](suficiencia-fe-vida-resultados.md) foi aprovada e implementada posteriormente, com ponte condicionada para S1 e vias preservadas |
| Clareza/perspicuidade | [Consolidação das seis famílias](../perfis/escritura/consolidacao-clareza-seis-familias.md) e [perfil parcial aprovado de Westminster I.7](../perfis/escritura/contrato-clareza-westminster.md) implementado | CL mínima, pontes e seis complementos aprovados documentalmente como compartilhados. Possibilidade, aquisição, exposições e condições permanecem distintas; [contrato formal mínimo](../specs/clareza-compartilhada/spec.md) aprovado e implementado em Prolegômenos, com ponte explícita de Westminster e [fichas de validação](clareza-compartilhada-resultados.md) |
| Cânon, passagens e identificação textual | [Revisão das seis famílias](../perfis/escritura/revisao-canon-estatuto-livros.md) concluída; encaminhamento aprovado e [contrato comparativo](../specs/canon-usos-comparados/spec.md) aprovado e implementado em perfis e comparação | API e tradução operacional aprovadas e implementadas; [fichas](../perfis/escritura/canon-usos-resultados.md) registram fontes, limites e validação. Catálogo comum completo e correspondências continuam em investigação; `Claim` permanece abstrato |
| Veracidade divina e ensino salvífico | [Revisão](revisao-veracidade-ensino-salvacao.md) e [consolidação das seis famílias](consolidacao-verdade-ensino-salvacao-seis-familias.md) concluídas; B permanece condicional | Formulação mínima, seis pontes e usos complementares aprovados como compartilhados; [contrato formal aprovado](../specs/verdade-ensino-salvacao-compartilhada/spec.md) implementado; ver [fichas](verdade-ensino-salvacao-resultados.md). Fidelidade interpretativa permanece independente |
| Inerrância e infalibilidade amplas | [Revisão própria das seis famílias](../perfis/escritura/revisao-inerrancia-infalibilidade.md), concluída em 12/12/2026 | Sem definição técnica uniforme aprovada; recorte BFM I × AG 2015 aprovado e [consolidado](../perfis/escritura/consolidacao-inerrancia-bfm-ag.md), com formulações e [contrato aprovados](../specs/inerrancia-bfm-ag/spec.md), implementados em perfis parciais e ponte; [fichas](../perfis/escritura/inerrancia-bfm-ag-resultados.md). Demais apoios/lacunas preservados. A verdade mínima salvífica não foi promovida a inerrância ampla |

Essas pendências não significam que as premissas do piloto devam virar axiomas globais. A aprovação de A e B foi para uso condicional; sua classificação confessional universal continua em investigação.

## 5. Primeiro desenvolvimento recomendado

**Recomendação inicial, já executada: começar pela autoridade normativa de C1.** Tratava-se de uma formulação já aprovada documentalmente e de uma lacuna efetiva da biblioteca; não dependia de reconstruir o arquivo histórico nem de acrescentar primeiro uma teoria completa de inspiração, cânon ou linguagem bíblica. A orientação atual de continuidade está no [balanço](balanco-sexta-etapa.md#como-continuar-e-encerrar-um-recorte).

O [contrato operacional](contrato-autoridade-normativa.md), elaborado após esta revisão, foi aprovado e implementado. Os pontos abaixo orientaram a especificação:

1. Reutilizar a redação e as fontes de C1 já aprovadas, com seus limites.
2. Fixar o sentido operacional de norma para fé e ensino, sem identificá-lo automaticamente a verdade de toda interpretação ou suficiência para todo assunto.
3. Distinguir o conteúdo atribuído à Escritura das decisões ou afirmações de ensino que serão avaliadas no modelo.
4. Explicitar a ponte interpretativa adotada e as hipóteses necessárias às consequências.
5. Escolher um exemplo pequeno e controles que distingam seguir uma norma, atribuir uma proposição e provar seu significado.
6. Distinguir a aprovação documental de C1 da aprovação adicional de seu recorte operacional formal.

Suficiência e clareza foram desenvolvidas posteriormente em recortes próprios, sem campos preenchidos com `True`. A eventual conjunção de resultados permanece uma conveniência a avaliar conforme os exemplos precisarem dela.

## 6. Resultado e limites desta revisão

**Continuação após C1:** o usuário aprovou o [contrato interpretativo detalhado de Efésios 4:25](../exemplos/contrato-efesios-4-25.md) e autorizou sua implementação. O exemplo separa dever, prática e endosso, usa negação exata e exige importação explícita. Passaram localmente o build de 72 tarefas, os doze arquivos de testes, as vinte e duas auditorias novas e a demonstração; ver [fichas dos resultados](../exemplos/efesios-4-25-resultados.md). Suficiência e clareza tiveram desenvolvimentos posteriores próprios, que não decorrem desse exemplo.

O inventário mostra três situações diferentes: necessidades estruturais já atendidas, conteúdo condicional já implementado e temas teológicos ainda sem representação substantiva. Também identifica nomes ou formas antigas que não precisam ser preservados.

**Revisão de suficiência e seus desenvolvimentos:** a [análise documental](../perfis/escritura/revisao-suficiencia-escrituras.md) conferiu o corpus das seis famílias e separou conteúdo salvífico, restrições à imposição e alcance amplo de fé e prática. A revisão inicial foi documental; os contratos de imposição e S1 foram aprovados e implementados posteriormente, com validações próprias registradas abaixo. Não há novo consenso aprovado das seis famílias.

O inventário inicial foi documental e não alterou o legado ou a classificação confessional. O desenvolvimento posterior de C1 acrescentou código nos módulos atuais e controles sintéticos: passaram localmente o build de 70 tarefas, onze arquivos de testes e a demonstração, com avisos tratados como erros. Os detalhes e limites dessa validação estão nas [fichas de C1](autoridade-normativa-resultados.md). Os resultados anteriores permanecem registrados separadamente nas respectivas fichas.

A revisão cobre apenas Escritura e fundamentos. Atributos divinos, Trindade, antropologia, encarnação, expiação e justificação terão inventários próprios conforme a sequência do plano. O GitHub não foi consultado.

**S1 nos Artigos implementada:** o usuário aprovou o [contrato detalhado](../perfis/escritura/contrato-suficiencia-conteudo-salvacao.md), mantendo a EUB em cotejo documental. Os dois novos perfis recebem uma premissa de suficiência independente da imposição. Passaram o build de 84 tarefas, quatorze arquivos de testes, vinte e três controles novos com vinte e cinco auditorias e o demonstrador; ver [fichas](../perfis/escritura/suficiencia-conteudo-salvacao-resultados.md). A classificação comum permanece em investigação. A documentação foi agrupada por assunto, com [índice](../README.md), sem alterar as decisões teológicas por essa reorganização.

**Implementação posterior:** o usuário aprovou o [contrato detalhado de imposição salvífica](../perfis/escritura/contrato-limites-imposicao-salvacao.md). Os perfis anglicano, dos Artigos metodistas e EUB preservam fundamentos documentais distintos, proibição e conformidade separadas e dois teoremas genéricos. Passaram no WSL o build de 84 tarefas, os treze arquivos de testes, vinte e sete controles novos com vinte e nove auditorias e a demonstração; ver [fichas](../perfis/escritura/limites-imposicao-salvacao-resultados.md). O GitHub não foi consultado.
