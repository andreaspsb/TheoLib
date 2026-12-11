# Contrato aprovado: suficiência mínima compartilhada

Data: 11 de dezembro de 2026.

**Estado:** contrato formal aprovado pelo usuário em 11/12/2026, após a aprovação documental de S1 e das pontes da [consolidação das seis famílias](../../perfis/escritura/consolidacao-suficiencia-seis-familias.md). A implementação está concluída e validada localmente; as [fichas dos resultados](../../prolegomenos/suficiencia-compartilhada-resultados.md) registram o estado da verificação. A aprovação documental e a aprovação desta API são decisões distintas, ambas registradas. O GitHub não foi consultado.

## 1. Objetivo e rastreabilidade

Representar em Prolegômenos a formulação aprovada: **“As Escrituras fornecem o conteúdo de ensino necessário à salvação.”**

Reutilizar a forma de lei já implementada nos [perfis de suficiência dos Artigos](../../perfis/escritura/contrato-suficiencia-conteudo-salvacao.md), com premissas explícitas e sem tornar a base comum dependente de um perfil. Os [fundamentos](../../fundamentos/fundamentos.md) regem o significado de compartilhado. A matriz de fontes e as pontes aprovadas permanecem na consolidação; este contrato não atribui a todas as fontes o mesmo método de prova.

O público continua sendo o mantenedor e leitores de teologia e Lean. Não há serviço, armazenamento, dados pessoais, nova dependência ou mudança de toolchain. A validação futura ocorrerá no WSL, conforme a base técnica atual.

## 2. Significado e domínio

O contexto fornece ensinamentos candidatos, seus significados e o juízo de necessidade salvífica. Um predicado separado indica fundamento escriturístico suficiente para o conteúdo. A premissa de suficiência declara, para todo ensinamento do contexto, que necessidade implica fundamento.

Esse predicado deve representar fundamento na Escritura quando o modelo for usado teologicamente. Um predicado arbitrário, ou a escolha constante `True`, não autentica essa relação. A documentação do modelo deve identificar o domínio, a fonte, a interpretação de necessidade e o critério de fundamento. O Lean verifica consequências dessas entradas, não certifica sua correspondência com a Bíblia real.

O domínio é didático e salvífico, não o conjunto de todas as condições concretas da vida humana. Um domínio finito pode testar a API; não comprova que todas as doutrinas reais necessárias à salvação foram catalogadas. Contextos vazios ou sem necessidade podem satisfazer a lei logicamente, mas não servem como única demonstração de conteúdo substantivo.

Não identificar fundamento com verdade sem premissa de veracidade própria. Não inferir necessidade a partir de fundamento, nem ausência de fundamento a partir de busca malsucedida ou falta de registro. A aprovação documental não fornece uma instância global dessa lei para todo modelo.

## 3. Arquitetura e API contratada

### 3.1 Localização canônica

Criar `TheoLib/Prolegomena/Sufficiency.lean`, no namespace `TheoLib.Prolegomena`. Mover para ele as definições genéricas existentes de contexto e suficiência e os dois teoremas de aplicação. Não criar uma segunda lei independente com o mesmo significado.

O módulo será independente de `TheoLib.Profiles` e de perfis documentais concretos. `TheoLib/Prolegomena.lean` o importará. O núcleo `TheoLib.Core` continua independente de Prolegômenos e dos perfis.

A localização em Prolegômenos evita mover uma premissa teológica para o núcleo puramente estrutural. Também evita importar `Profiles.Salvation` para disponibilizar suficiência compartilhada.

### 3.2 Assinaturas de referência

Esboço de referência do contrato. A implementação compilada está em [Prolegomena/Sufficiency.lean](../../../TheoLib/Prolegomena/Sufficiency.lean); os comentários abaixo resumem os tipos dos resultados:

```lean
namespace TheoLib.Prolegomena

universe u

structure SalvationTeachingContext where
  Teaching : Type u
  meaning : Teaching → Prop
  necessaryForSalvation : Teaching → Prop

structure SalvationContentSufficiency (C : SalvationTeachingContext.{u})
    (supported : C.Teaching → Prop) : Prop where
  supportsNecessary : ∀ t, C.necessaryForSalvation t → supported t

-- Resultados: assinaturas de referência, não declarações implementadas.
-- supported_of_necessary_for_salvation:
--   SalvationContentSufficiency C supported →
--   ∀ t, C.necessaryForSalvation t → supported t
-- not_necessary_for_salvation_of_unsupported:
--   SalvationContentSufficiency C supported →
--   ∀ t, ¬ supported t → ¬ C.necessaryForSalvation t
-- salvation_sufficiency_of_grounding_inclusion:
--   SalvationContentSufficiency C specific →
--   (∀ t, specific t → shared t) →
--   SalvationContentSufficiency C shared

end TheoLib.Prolegomena
```

Os dois primeiros resultados mantêm os parâmetros explícitos, a ordem dos argumentos e o universo da API existente. O terceiro terá `C`, `specific`, `shared`, a premissa de suficiência e a inclusão de fundamentos como argumentos explícitos. Sua prova transportará a lei por inclusão ponto a ponto; não usará um novo axioma teológico ou lógica clássica desnecessária.

Não criar neste incremento um catálogo de livros, um mecanismo de derivação exegética ou uma teoria modal. O significado de fundamento continua fornecido, como na API atual. Uma ligação futura a `ScriptureModel` exigirá contrato interpretativo próprio; a referência nominal a Escritura não deve ser apresentada como tal ligação já implementada.

### 3.3 Compatibilidade dos perfis

`TheoLib/Profiles/Salvation.lean` importará o módulo canônico e manterá os nomes públicos antigos de contexto, suficiência e dos dois teoremas. Usar abreviações e aliases explícitos de construtores e projeções onde necessário, sem duplicar estruturas ou exigir conversão de dados. A compatibilidade inclui construção por campos, acesso a `Teaching`, `meaning`, `necessaryForSalvation`, `supportsNecessary` e nomes qualificados de construtores e projeções.

Os registros `Anglican.SalvationSufficiency` e `MethodistArticles.SalvationSufficiency` continuarão fornecendo a lei com `ArticlesGrounding.supported`. As APIs de imposição e clareza continuarão aceitando os mesmos contextos. Os imports públicos existentes devem funcionar; o novo import de Prolegômenos não pode disponibilizar perfis silenciosamente.

As qualificações `Prolegomena.*` serão as formas canônicas em novos exemplos de suficiência compartilhada. Nomes antigos permanecerão disponíveis sem avisos de depreciação neste incremento, pois a verificação trata avisos como erros.

## 4. Fundamento compartilhado e testemunhos documentais

O predicado `shared` representa a abstração de fundamento escriturístico adotada para a aplicação. O predicado `specific` pode representar uma via documental identificada. A passagem requer fornecer `∀ t, specific t → shared t`, documentando por que a inclusão é adequada. Não se presume a inclusão inversa ou equivalência entre os predicados.

Nos Artigos, por exemplo, uma premissa explícita relacionando leitura ou prova ao fundamento adotado permite transportar a suficiência já fornecida pelo perfil. Isso não cria a lei do perfil a partir da mera existência de `ArticlesGrounding`.

O perfil EUB de imposição não fornece suficiência positiva. Não acrescentar `Eub.SalvationSufficiency` por esta migração. Sua eventual representação específica continuará exigindo o desenho das vias de revelação e estabelecimento. A aprovação de S1 comum não resolve automaticamente essa extensão da API.

Não criar seis registros idênticos somente para reproduzir as seis linhas documentais. As fontes justificam o escopo comum na documentação; não são provas Lean extraídas automaticamente dos documentos. Novos registros de perfil só se justificam quando representarem condições ou vias próprias sob contrato.

## 5. Resultados e independências

Com suficiência e necessidade fornecidas, obter fundamento. Com suficiência e uma prova de ausência de fundamento, refutar necessidade. Com uma inclusão documentada de fundamentos, transportar suficiência para o predicado de destino.

Esses resultados não determinam:

- Verdade de todo ensinamento fundamentado, sem uma ponte adicional de veracidade.
- Necessidade de todo ensinamento fundamentado.
- Existência de ensinamentos necessários ou completude factual do domínio escolhido.
- Proibição, permissão ou prática de imposição como necessário à salvação.
- Entendimento efetivo, iluminação, eficácia salvífica ou salvação de uma pessoa.
- Clareza, cânon ou suficiência ampla de fé e prática.

`SalvationImpositionLimit` permanece uma premissa independente. Uma lei de suficiência não deve passar a preencher automaticamente a norma de imposição; a norma tampouco fornece suficiência positiva.

## 6. Critérios de aceite e controles

Os controles devem conter provas positivas e contramodelos construtivos das inferências indevidas. Erros de resolução de nomes, isoladamente, não substituem contramodelos semânticos.

| Dado / quando | Resultado esperado |
|---|---|
| Contexto com pelo menos dois candidatos distintos classificados como necessários e premissa de suficiência | O resultado público obtém fundamento para ambos; o caso não é vacuamente satisfeito |
| Suficiência e prova de que um terceiro candidato não é fundamentado | O resultado público refuta sua necessidade |
| Candidato fundamentado que não é necessário | Modelo aceito; não há conversão automática de fundamento em necessidade |
| Significado falso em um candidato sintético fundamentado | Modelo lógico aceito sem hipótese de veracidade; não se conclui sua verdade. O exemplo não classifica uma doutrina real como falsa |
| Mesmo contexto e mesmos fundamentos, mas outra classificação de necessidade, com um necessário sem fundamento | Construir a refutação da lei de suficiência; não existe testemunho automático para qualquer modelo |
| Suficiência com norma de imposição que deixa um não fundamentado sem proibição | Modelo aceito e limite de imposição refutado |
| Limite de imposição, mas um necessário sem fundamento | Modelo aceito e suficiência refutada |
| Suficiência para `specific` e inclusão explícita em `shared` | O terceiro teorema produz suficiência para `shared` |
| Fundamento adicional em `shared` que não pertence a `specific` | Contramodelo à inclusão inversa; o transporte não prova equivalência |
| Suficiência somente no destino, sem inclusão apropriada de volta | Contramodelo ao transporte inverso; não se obtém suficiência na origem |
| Modelo sem candidatos necessários | Pode satisfazer a lei; não se deriva existência de necessidade ou conteúdo substantivo |
| Lei sobre candidatos, sem premissas sobre leitores, norma ou prática | Não se obtém entendimento, imposição ou recepção efetiva; preservar os controles existentes dessas separações |
| Importação apenas de `TheoLib.Prolegomena` | API canônica disponível; nomes concretos de perfis continuam indisponíveis |
| Imports antigos e nomes antigos de contexto, lei, construtores, projeções e resultados | Compilam contra as mesmas definições; sem conversões, avisos novos ou ativação de perfis |
| Dois perfis dos Artigos e clareza de Westminster existentes | Seus controles continuam passando sem alteração de significado |

Auditar com `#print axioms` os três resultados canônicos e as provas novas pertinentes. Exigir ausência de axiomas teológicos globais, `sorry` e `sorryAx`. Se um controle lógico exigir axiomas padrão do Lean, identificá-los sem confundi-los com premissas teológicas fornecidas como argumentos.

## 7. Impactos e acompanhamento da execução

Após aprovação deste contrato, a implementação afetará o novo módulo, o agregador de Prolegômenos, a camada de compatibilidade de `Profiles/Salvation.lean`, os testes de importação e um novo `tests/SharedSalvationSufficiency.lean`. O workflow incluirá esse teste e preservará os filtros de caminhos. A demonstração atual não precisa receber novo conteúdo teológico somente para exercitar uma exportação já coberta pelos testes.

Executar os testes novos, os quinze testes existentes e o build da biblioteca e demonstração no WSL, com avisos tratados como erros. Registrar as fontes, os resultados públicos, os controles e a validação real em fichas de resultados de Prolegômenos. O desenho inicial não executou o build; a implementação posterior exige a validação completa aqui prevista.

O [plano de implementação](../../implementation_plan.md) acompanha a sequência executada. A implementação é lógica da biblioteca Lean; as verificações de conformidade correspondem ao escopo de `$squad-quality`. Não houve delegação a agentes.

**Conclusão:** S1, suas pontes e este contrato foram aprovados. API comum, migração e controles estão implementados e validados localmente: 93 tarefas de build, dezesseis arquivos de testes, demonstração e vinte e quatro auditorias novas sem dependência de axiomas. As fichas registram os limites e os resultados. Sem commit, push ou consulta ao GitHub nesta execução.
