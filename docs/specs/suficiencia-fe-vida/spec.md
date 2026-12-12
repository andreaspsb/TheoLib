# Contrato aprovado: suficiência material para fé e vida

Data: 12 de dezembro de 2026.

**Estado:** desenho autorizado após aprovação explícita da formulação material, das seis pontes e dos usos complementares da [consolidação](../../perfis/escritura/consolidacao-suficiencia-fe-vida-pratica.md). O usuário aprovou este contrato em resposta própria, autorizando sua implementação. Código e controles implementados e validados no WSL; resultados nas [fichas](../../prolegomenos/suficiencia-fe-vida-resultados.md). Não houve consulta ao GitHub.

## 1. Formulação e alcance

> As Escrituras fornecem o ensino necessário à fé e à vida cristãs.

O domínio é o ensino necessário para crer e viver como cristão, incluindo princípios de conduta, nos limites aprovados. Não corresponde a todo conhecimento ou à prescrição singular de cada decisão circunstancial.

O contrato representa uma lei fornecida sobre candidatos e juízos de necessidade/fundamento. Não identifica automaticamente quais ensinamentos reais pertencem ao domínio, não certifica um catálogo completo, não torna suficiente qualquer predicado chamado `supported` e não interpreta a Bíblia a partir dos nomes das declarações.

As fontes, edições, localizadores e seis pontes estão na consolidação e na revisão complementar. A evidência é reaproveitada; não há nova conferência direta neste desenho. O registro comum não declara equivalência de catecismo, homilia, regras de sociedades e confissões, nem incorpora todas as suas aplicações ou teses.

## 2. Representação aprovada

Módulo `TheoLib/Prolegomena/FaithLifeSufficiency.lean`, importando apenas `TheoLib.Prolegomena.Sufficiency`, no namespace `TheoLib.Prolegomena`.

Receber:

- `Teaching : Type u`: candidatos do domínio fornecido.
- `necessaryForFaithLife : Teaching → Prop`: juízos fornecidos de necessidade para fé/vida.
- `supported : Teaching → Prop`: juízos fornecidos de fundamento escriturístico adequado.

Não criar outro contexto que replique os campos de `SalvationTeachingContext`. A nova lei aceita o tipo de candidatos e os predicados diretamente; pode usar `C.Teaching` de um contexto existente, sem identificar a necessidade maior com `C.necessaryForSalvation`. Significados podem ser recebidos separadamente nas aplicações e controles, sem que esta lei os certifique.

Assinatura aprovada, implementada no módulo indicado:

```lean
namespace TheoLib.Prolegomena

universe u

structure FaithLifeContentSufficiency (Teaching : Type u)
    (necessaryForFaithLife supported : Teaching → Prop) : Prop where
  supportsNecessary : ∀ t, necessaryForFaithLife t → supported t

end TheoLib.Prolegomena
```

O registro é uma premissa teológica explícita, sem axioma global, instância padrão ou algoritmo de decisão. Não é alias de S1: a classe de necessidade e seu alcance são diferentes. Uma estrutura com a mesma forma implicativa não prova a equivalência entre essas classes.

Não há campo de veracidade, interpretação ou conformidade. A aplicação real deve documentar o candidato, o juízo de necessidade e o fundamento; falta de registro ou busca malsucedida não prova negação de fundamento.

## 3. Quatro resultados aprovados

Os argumentos abaixo são explícitos, na ordem indicada; todos ficam em Prolegômenos, sem importar perfis.

### 3.1 Aplicar suficiência

`supported_of_necessary_for_faith_life Teaching necessary supported hSufficiency t hNecessary`

Com `hSufficiency : FaithLifeContentSufficiency Teaching necessary supported` e `hNecessary : necessary t`, concluir `supported t`.

Não concluir `necessary t` a partir de fundamento, significado verdadeiro, dever de endossar ou cumprimento de uma ação.

### 3.2 Refutar necessidade

`not_necessary_for_faith_life_of_unsupported Teaching necessary supported hSufficiency t hUnsupported`

Com a lei e `hUnsupported : ¬ supported t`, concluir `¬ necessary t`, construtivamente. A hipótese é prova de negação, não ausência de evidência em cadastro. A conclusão não determina o valor de verdade do ensino ou sua proibição eclesial.

### 3.3 Transportar fundamento

`faith_life_sufficiency_of_grounding_inclusion Teaching necessary specific shared hSufficiency hInclusion`

Com lei para `specific` e `hInclusion : ∀ t, specific t → shared t`, concluir lei para `shared`, mantendo o mesmo domínio necessário.

Essa direção admite passagem para um predicado de fundamento que receba os casos anteriores. Não fornece a inclusão inversa ou identidade entre leitura, prova, consequência boa e necessária, contenção necessária, revelação e estabelecimento.

### 3.4 Ponte para S1

```lean
salvation_sufficiency_of_faith_life_sufficiency
  (C : SalvationTeachingContext.{u})
  (necessaryForFaithLife faithLifeGrounding salvationGrounding : C.Teaching → Prop)
  (hSufficiency : FaithLifeContentSufficiency C.Teaching
    necessaryForFaithLife faithLifeGrounding)
  (hDomain : ∀ t, C.necessaryForSalvation t → necessaryForFaithLife t)
  (hGrounding : ∀ t, faithLifeGrounding t → salvationGrounding t) :
  SalvationContentSufficiency C salvationGrounding
```

Assinatura aprovada. A prova aplica inclusão do domínio, suficiência maior e ponte de fundamento, nessa ordem. A inclusão global de fundamentos é premissa suficiente aprovada; não é tratada como necessária para toda outra ponte possível.

O primeiro recorte usa **o mesmo tipo de candidatos** `C.Teaching`. Não se cria correspondência automática entre catálogos diferentes ou entre significados. Uma tradução entre identificadores de tipos distintos exigirá desenho próprio.

Mesmo quando os fundamentos coincidirem na aplicação, a inclusão de domínio continua exigida. Quando o domínio estiver incluído mas os critérios de fundamento diferirem, sua ponte continua exigida. Não fornecer a lei maior a partir de S1 ou supor equivalência das duas leis.

## 4. Preservação das vias confessionais e da API

Não alterar `SalvationTeachingContext`, `SalvationContentSufficiency`, seus construtores, projeções, recursores ou resultados. Não modificar os contextos de autoridade, as leis de imposição, os dois exemplos, os perfis ou o legado. Exportar a nova lei pelo agregador de Prolegômenos; não há migração do código existente.

Não criar seis registros idênticos para as seis linhas documentais. O predicado abstrato de fundamento pode receber uma via documental por inclusão justificada, sem declarar que os métodos são idênticos.

Os controles devem distinguir, ao menos, os predicados sintéticos de expressão e consequência de Westminster dos predicados de expressão e contenção necessária de 1689. Esses juízos são entradas do modelo, não implementações de exegese, cálculo de consequência ou conteúdo automaticamente extraído das confissões. Um controle com uma das vias ausente deve mostrar que isso não elimina a via alternativa.

A aprovação comum não incorpora a tese completa sobre novas revelações, todas as regras metodistas, todas as interpretações catequéticas ou um catálogo normativo global de ensinamentos necessários. Nenhum complemento documental é convertido em axioma Lean.

## 5. Controles exigidos

Arquivo `tests/FaithLifeSufficiency.lean`, importando diretamente o novo módulo.

| Grupo | Critério de aceite |
|---|---|
| Aplicação não vazia | Pelo menos dois candidatos necessários com fundamento; aplicar os dois primeiros resultados, incluindo um candidato sem fundamento e não necessário |
| Dados não fornecem lei | Contexto com necessidade positiva e fundamento ausente refuta o registro, sem depender de erro de definição |
| Fundamento não implica necessidade | Candidato fundamentado fora da classe necessária |
| Norma, verdade e prática separadas | Exibir lei material com significado não satisfeito; mostrar que autoridade/posição conforme e prática fornecidas não geram fundamento. A lei material não impõe endosso, não realiza ação e não cria norma de imposição |
| Escopo maior que S1 | Modelo que satisfaz S1, mas tem candidato necessário à fé/vida sem fundamento e fora do necessário salvífico; refutar lei maior |
| Inclusão de domínio indispensável | Lei maior e ponte de fundamento verdadeiras, mas necessidade salvífica fora do domínio e sem fundamento; S1 pode falhar |
| Inclusão de fundamento indispensável | Lei maior e inclusão de domínio verdadeiras, mas candidato salvífico com fundamento maior sem fundamento de destino; S1 pode falhar |
| Ponte positiva | Fornecer lei maior e as duas inclusões; obter registro S1 e aplicar sua API antiga, sem alterar seus tipos |
| Direção do transporte | Verificar inclusão `specific → shared`; exibir transporte não reversível e evitar equivalência implícita |
| Vias documentais | Predicados de expressão/consequência e expressão/contenção mantidos distintos; uma via ausente com a outra presente ainda fornece fundamento. Ausência de registro não prova negação de todas as vias |
| Limite do domínio | Candidato fora de `necessaryForFaithLife` pode ficar sem fundamento; a lei não completa a classificação nem o catálogo. Restringir a classe necessária é possível; ampliá-la sem premissa pode falhar |
| Vacuidade | Tipo vazio ou nenhuma necessidade satisfazem a lei sem casos; conservar aplicação positiva não vazia. Não extrair existência, leitura, compreensão ou salvação pessoal |
| Compatibilidade | Contextos genéricos e universos; tipos/construtores/projeções antigos preservados; import direto não traz autoridade, perfis, exemplos ou legado; entradas públicas exportam o módulo novo |

Os controles que instanciem autoridade, conformidade ou normas de imposição ficam no arquivo existente apropriado (`tests/ScriptureAuthority.lean` ou `tests/SalvationImposition.lean`), que pode importar o agregador público sem mudar a fronteira do novo teste direto. Documentar a correspondência exata entre esses controles e os critérios acima nas fichas.

Auditar os quatro resultados novos e todas as declarações novas de controle sem dependência de axiomas; sem `sorry`, `admit` ou premissas teológicas globais. A auditoria verifica a dependência lógica, não a fidelidade documental.

## 6. Integração e validação aprovadas

1. Criar os controles da API proposta e confirmar sua ausência antes da implementação, distinguindo erro de ambiente de falta de declaração.
2. Implementar o módulo, os quatro resultados e a exportação; preservar a API e os perfis antigos. Verificar os contramodelos e as duas inclusões da ponte separadamente.
3. Incluir o novo teste no workflow mantendo filtros e atualizar as verificações de entrada pública. A suíte prevista contém os 24 arquivos atuais mais o novo: **25 arquivos**.
4. Rodar no WSL o teste novo, o build `lake build --wfail TheoLib theolib`, os 24 testes anteriores com os controles complementares e a demonstração. Tratar avisos como erros.
5. Publicar `docs/prolegomenos/suficiencia-fe-vida-resultados.md` com fonte por referência, domínio, hipóteses, vias, limites e validação real. Conferir as referências alteradas e atualizar plano/índice; não repetir a narrativa em documentos sem mudança de estado.

Sem mudança de dependências, toolchain ou filtros de CI. Não consultar o GitHub; commit e push dependem de solicitação própria. A implementação foi autorizada pela aprovação específica do contrato, recebida em 12/12/2026.

## 7. Continuidade

O [plano de implementação](../../implementation_plan.md) registra a sequência aprovada. Formulação material, seis pontes e usos complementares estão aprovados como compartilhados; API e controles receberam aprovação própria e foram implementados. Resultados e validação efetiva nas [fichas](../../prolegomenos/suficiencia-fe-vida-resultados.md). A sexta etapa permanece em andamento.
