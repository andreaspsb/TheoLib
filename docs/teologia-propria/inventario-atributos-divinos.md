# Atributos divinos: inventário inicial da sexta etapa

Data: 12 de dezembro de 2026.

**Estado:** inventário técnico-editorial concluído após aprovação do encerramento do primeiro ciclo de Escritura e fundamentos e de seus adiamentos. A sexta etapa continua em andamento. A formulação mínima de conhecimento recebeu aprovação posterior própria; o contrato foi aprovado posteriormente e implementado, com validação e limites nas [fichas](conhecimento-divino-resultados.md). Sem consulta ao GitHub.

## 1. Finalidade e base da revisão

Identificar o que o código atual permite representar, o que o legado apenas anuncia e qual trabalho falta antes de propor definições, premissas e consequências sobre atributos divinos. O [plano](../plano-longo-prazo.md) autoriza desenvolver esse tema nos módulos atuais; não há obrigação de recriar nomes ou editar os placeholders históricos.

Foram inspecionados [Attributes.lean legado](../../TheoLib/Legacy/TheologyProper/Attributes.lean), [Ontology.lean](../../TheoLib/Core/Ontology.lean), [Temporal.lean](../../TheoLib/Core/Temporal.lean), [Contexts.lean](../../TheoLib/Core/Contexts.lean) e a [premissa de veracidade do piloto](../../TheoLib/Prolegomena/Scripture.lean). A arquitetura de [modelos explícitos e premissas separadas](../arquitetura/nucleo-conceitual.md) permanece vigente.

Esta entrega não é conferência documental de doutrinas. As referências bíblicas nos comentários legados identificam intenções históricas, não leituras verificadas neste inventário. Nenhuma classificação comum é obtida do nome de uma declaração Lean ou da lista de atributos do arquivo antigo.

## 2. O que existe na biblioteca atual

| Recurso | O que oferece | Limite para atributos |
|---|---|---|
| `Ontology` | Pessoas, naturezas, atribuição e classificações divina/humana fornecidas | Não define existência, unicidade, conhecimento, poder, composição ou perfeição moral |
| `IsDivinePerson` | Relação com alguma natureza classificada como divina | Não contém os atributos nem certifica que a classificação represente a divindade real |
| `TrinityContext` e `ChristologyContext` | Designadores e relações com naturezas, sob leis explícitas | Não substituir pessoa, natureza ou locutor por um único objeto global; os atributos não são herdados apenas por nomear os designadores |
| `TemporalModel` | Momentos e existência temporal fornecidos | Não há ordem, persistência ou definição de eternidade. Existência em todos os momentos e atemporalidade são questões distintas de representação |
| `StateModel` | Estados atribuídos e exclusividade opcional por pessoa/momento | Exclusividade num momento não é invariância entre momentos. A ausência de tempo em `hasNature` não prova imutabilidade divina |
| `DivineAffirmationModel` e `DivineTruthfulness` | Atribuição divina e verdade das afirmações no domínio de um `ScriptureModel` | B é premissa local do modelo, não teoria de toda fala divina ou identificação de um locutor com uma pessoa/natureza |
| Veracidade e ponte de representação | Leis sobre significados atribuídos e transporte condicionado | Não fornecem automaticamente conhecimento, impossibilidade de mentira, poder ou outros atributos |

Há vocabulário estrutural reutilizável. Não há um módulo atual de atributos divinos que substitua semanticamente a lista legada. A existência desse vocabulário não dispensa fundamentação documental ou contrato próprio.

## 3. Inventário dos dez atributos anunciados no legado

O arquivo contém dez axiomas e dois teoremas históricos. Os nomes abaixo são localizadores, não compromissos de nomenclatura ou de classificação compartilhada.

| Tema | Enunciado legado e limitação | Desenvolvimento a investigar |
|---|---|---|
| Eternidade | `divine_eternity : ∀ (_t : Time), True`; não relaciona um sujeito à existência ou ao tempo | Definir qual noção as fontes sustentam e distinguir duração, existência temporal e atemporalidade; não extrair existência de um domínio temporal possivelmente vazio |
| Onisciência | `divine_omniscience : ∀ p, p ∨ ¬ p → True`; não há relação de conhecer | Identificar sujeito, conteúdos e alcance do conhecimento; separar verdade, conhecimento, crença e a disponibilidade de candidatos no modelo |
| Onipotência | `divine_omnipotence : True`; não há ações, capacidade ou possibilidade | Delimitar ações e condições; comparar as qualificações documentais antes de decidir como representar possibilidade e capacidade |
| Imutabilidade | `divine_immutability : True`; não trata natureza, propósito ou mudança | Distinguir o que se conserva e sob qual domínio/tempo; não equiparar todo estado possível à natureza divina ou confundir exclusividade com invariância |
| Simplicidade | `divine_simplicity : True`; não define partes, composição ou relação dos atributos | Conferir significado e alcance nas seis famílias antes de escolher representação; `Nature` sozinho não fornece uma tese sobre composição |
| Santidade | `divine_holiness : True`; não há domínio de avaliação moral | Delimitar a afirmação positiva, seu portador e as relações de avaliação necessárias; não torná-la sinônimo de outro atributo pela definição |
| Amor | `divine_love : True`; não identifica relação ou destinatários | Investigar os sentidos e domínios documentais antes de escolher relações e quantificadores |
| Veracidade | `divine_truthfulness : True`; não representa conteúdo ou fala | A premissa B atual é um ponto de contato parcial; uma extensão ao atributo deve identificar seu domínio e sujeito, sem promover B a tese universal comum por importação |
| Justiça | `divine_justice : True`; não há ações, juízos ou critério | Definir o recorte e suas relações antes de derivar consequências; não antecipar um modelo completo de expiação |
| Misericórdia | `divine_mercy : True`; não há benefício, destinatário ou situação | Delimitar conteúdo, alcance e relações com outros atributos; não concluir sua identidade ou incompatibilidade com justiça sem premissas próprias |

A divisão histórica entre atributos comunicáveis e incomunicáveis não foi adotada automaticamente como classificação comum do novo módulo. A comparação deverá justificar a terminologia quando ela for usada.

## 4. As duas consequências anunciadas não estão formalizadas

| Declaração legada | O que a prova realmente faz | Trabalho ainda necessário |
|---|---|---|
| `god_neither_deceives_nor_is_deceived : True` | Usa apenas `divine_truthfulness` para concluir `True`; não usa onisciência nem representa engano ou ser enganado | Distinguir conhecimento, afirmação falsa, crença, intenção e eventual linguagem modal; as fontes e o contrato precisam justificar a conclusão e suas dependências |
| `holiness_and_justice_require_atonement : True` | Usa apenas `divine_holiness` para concluir `True`; não usa justiça ou representa necessidade de expiação | Tratar como questão transversal futura de atributos, pecado e expiação; não restaurar o nome como consequência já aprovada |

Isso descreve a insuficiência expressiva dos enunciados formais históricos. Não é demonstração de falsidade das doutrinas anunciadas ou obrigação de conservar esses dois teoremas no desenvolvimento atual.

## 5. Critérios para os próximos recortes

1. Começar pela pergunta documental e comparar as seis famílias do [corpus](../fundamentos/matriz-confessional.md). Complementos novos devem responder a lacunas e conservar fonte, edição, localizador e função.
2. Identificar o portador do atributo e o domínio de conteúdos, relações, ações ou momentos. Preservar a distinção entre pessoas e naturezas do núcleo e não supor existência/cardinalidade pela estrutura dos dados.
3. Distinguir definição, classificação, premissa e consequência. Um predicado constante ou campo chamado pelo nome do atributo não valida seu sentido documental.
4. Não definir conhecimento apenas como verdade, poder como toda proposição, imutabilidade como identidade de todo estado ou veracidade como inexistência de intérpretes falíveis. Essas escolhas eliminariam diferenças que a investigação precisa examinar.
5. Exigir aplicações positivas não vazias e contramodelos das inferências indevidas de cada contrato. A validação deverá ocorrer no WSL quando houver código, com avisos como erros e auditorias pertinentes.
6. Não criar um registro geral que imponha todos os atributos de uma vez. Desenvolver recortes pequenos, com hipóteses explícitas e APIs compatíveis; acrescentar perfis somente quando houver contribuição documental própria.

O [encerramento do primeiro ciclo de Escritura](../prolegomenos/balanco-sexta-etapa.md#encerramento-do-primeiro-ciclo-de-escritura-e-fundamentos) mantém seus adiamentos. Não é necessário resolver todos eles antes de iniciar atributos; retomá-los quando uma dependência concreta exigir.

## 6. Primeiro recorte autorizado

**Conhecimento divino/onisciência: revisão documental comparativa das seis famílias.**

O usuário autorizou esse primeiro recorte e a [revisão documental](revisao-conhecimento-divino.md) foi concluída. A [consolidação própria](consolidacao-conhecimento-divino.md), autorizada em seguida, foi aprovada quanto à formulação mínima, às seis pontes e aos quatro usos complementares. O [contrato](../specs/conhecimento-divino-minimo/spec.md) recebeu aprovação posterior própria e foi implementado. O tema corresponde a uma lacuna substantiva: o legado não representa conhecimento e o núcleo atual não possui essa relação. A revisão poderá delimitar o primeiro modelo de atributo sem reproduzir os registros de verdade de Prolegômenos sob outro nome.

Perguntas iniciais:

- Como cada fonte descreve conhecimento e sabedoria, e em que domínio emprega expressões de totalidade?
- Que conteúdos e qualificações são efetivamente mencionados, incluindo referências temporais ou possibilidades quando presentes?
- O que pode ser compartilhado e o que exige perfil próprio ou investigação adicional?
- Que relação será necessária entre sujeito, conteúdo, verdade e conhecimento, sem confundir informação disponível num catálogo com completude do conhecimento divino?

A revisão propôs “Nenhuma verdade está oculta ao conhecimento de Deus”, posteriormente aprovada com as seis pontes e os usos complementares. O contrato e os controles receberam aprovação própria e foram implementados. Veracidade, eternidade, poder, imutabilidade e demais atributos continuarão no inventário, sem receber aprovação por associação.

## 7. Verificação desta entrega

Inspeção local do código e dos registros do projeto, com conferência dos destinos das referências alteradas. Não houve nova consulta primária de fontes teológicas, alteração Lean, build, teste, commit, push ou consulta ao GitHub. Os resultados anteriores do projeto não foram reexecutados para uma mudança documental.

O inventário, a primeira revisão e a consolidação de conhecimento divino estão concluídos; a formulação, suas pontes e os usos complementares foram aprovados como compartilhados. O contrato foi aprovado e implementado, com resultados nas fichas. O primeiro ciclo de Escritura e seus adiamentos foram aprovados em decisão própria; a sexta etapa continua em andamento.
