# Contrato aprovado: comunicação divina mínima compartilhada

Data: 11 de dezembro de 2026.

**Estado:** contrato formal aprovado pelo usuário em 11/12/2026 e implementado em Prolegômenos. A aprovação documental da formulação mínima, das seis pontes e dos usos complementares da [consolidação](../../prolegomenos/consolidacao-comunicacao-divina-seis-familias.md) foi separada da aprovação da quantificação, API e controles deste contrato. As [fichas](../../prolegomenos/comunicacao-divina-compartilhada-resultados.md) registram limites e validação. A veracidade permanece premissa separada; não houve consulta ao GitHub.

## 1. Objetivo e requisitos

Representar a formulação **CD mínima**: “Deus comunica, por meio das Escrituras do Antigo e do Novo Testamento, o ensino necessário à salvação.” O identificador documental distingue o recorte de C1–C6, S1, clareza mínima e da premissa A universal do piloto.

| ID | Requisito |
|---|---|
| CD1 | Para cada ensino necessário no contexto fornecido, apresentar uma afirmação ligada a esse ensino e atribuída tanto à Escritura quanto a Deus |
| CD2 | Conservar separados os identificadores de ensino e de afirmação, suas interpretações e os juízos de atribuição |
| CD3 | Não fornecer validade do significado sem veracidade e uma ponte semântica explícitas |
| CD4 | Reutilizar S1 e A por relações demonstradas; não promover CD mínima a A universal |
| CD5 | Preservar as APIs atuais, os perfis e as fronteiras de importação; sem axiomas teológicos globais |

As fontes e leituras aprovadas permanecem na consolidação. A API não codifica uma teoria de composição, autores, idiomas ou cânon. O papel dos escritores humanos é preservado documentalmente, sem nova ontologia de autores neste incremento.

## 2. Escolha operacional aprovada

Usar **testemunhas por ensino**, em um domínio de afirmações que pode ser mais amplo que o salvífico. A lei se aplica a `necessaryForSalvation`; não é preciso restringir globalmente `S.Claim` nem atribuir a Deus todas as suas afirmações.

Para cada ensino necessário `t`, exigir **uma mesma afirmação** `c` com três condições: `S.affirmed c`, `L.expresses c t` e `D.affirms c`. Testemunhas podem variar entre ensinamentos; não há unicidade, função de escolha global ou garantia para todas as representações possíveis do mesmo ensino.

A frase natural aprovada não escolheu essa quantificação formal. O usuário aprovou essa quantificação ao aprovar o presente contrato. O conteúdo didático permanece no domínio fornecido, sem catálogo certificado de todas as necessidades salvíficas reais. O teste de domínio vazio não será apresentado como evidência teológica positiva.

## 3. Dados e premissa

Módulo implementado: `TheoLib/Prolegomena/DivineCommunication.lean`, importando `Prolegomena.Scripture` e `Prolegomena.Sufficiency`, no namespace `TheoLib.Prolegomena`. Não alterar `Core.Scripture`, `SalvationTeachingContext` ou os registros A e B.

Assinaturas aprovadas e implementadas:

```lean
namespace TheoLib.Prolegomena

universe u v

structure ScripturalTeachingLink (C : SalvationTeachingContext.{u})
    (S : ScriptureModel.{v}) where
  expresses : S.Claim → C.Teaching → Prop

def ScripturallyExpressed {C : SalvationTeachingContext.{u}}
    (S : ScriptureModel.{v}) (L : ScripturalTeachingLink C S)
    (t : C.Teaching) : Prop :=
  ∃ c, S.affirmed c ∧ L.expresses c t

def DivinelyCommunicated {C : SalvationTeachingContext.{u}}
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) (t : C.Teaching) : Prop :=
  ∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c

structure SalvationDivineCommunication (C : SalvationTeachingContext.{u})
    (S : ScriptureModel.{v}) (D : DivineAffirmationModel S)
    (L : ScripturalTeachingLink C S) : Prop where
  communicatesNecessary : ∀ t, C.necessaryForSalvation t →
    DivinelyCommunicated S D L t

end TheoLib.Prolegomena
```

`L.expresses` é um julgamento interpretativo fornecido. Não identifica os tipos, não impõe correspondência total ou injetiva e não traz prova embutida de relação entre `S.meaning` e `C.meaning`. A fidelidade documental dessa ligação exige revisão, como as atribuições do núcleo atual.

`ScripturallyExpressed` tem sentido estreito: existência de uma afirmação atribuída à Escritura que exprime o ensino. Não é alias para qualquer fundamento de leitura, prova, dedução ou revelação dos perfis. A passagem de uma dessas vias a essa existência precisa de justificativa adicional.

Criar os objetos `S`, `D` e `L` não fornece a lei CD. Nenhum construtor, instância padrão ou importação a preencherá automaticamente.

## 4. Quatro resultados públicos implementados

As assinaturas abaixo fixam argumentos e dependências. `C : SalvationTeachingContext.{u}`, `S : ScriptureModel.{v}`, `D : DivineAffirmationModel S` e `L : ScripturalTeachingLink C S` serão argumentos explícitos comuns.

### 4.1. Testemunha de comunicação

`divine_communication_witness_of_necessary C S D L hCommunication t hNecessary`

- Hipóteses: `hCommunication : SalvationDivineCommunication C S D L` e `hNecessary : C.necessaryForSalvation t`.
- Conclusão: `∃ c, S.affirmed c ∧ L.expresses c t ∧ D.affirms c`.
- Método: aplicar a lei fornecida e expor a testemunha. Não concluir qualquer significado.

### 4.2. Suficiência para o fundamento explicitamente definido

`salvation_sufficiency_of_divine_communication C S D L hCommunication`

- Hipótese: CD mínima para os modelos fornecidos.
- Conclusão: `SalvationContentSufficiency C (ScripturallyExpressed S L)`.
- Método: conservar a testemunha escriturística e descartar o componente de atribuição divina.

O resultado estabelece a direção CD → S1 **para esse fundamento**. Não preenche os perfis anglicano/metodista nem prova suficiência para um predicado arbitrário. O transporte para outro fundamento pode reutilizar o teorema existente de inclusão, quando sua premissa for fornecida.

### 4.3. Ponte a partir de suficiência e A universal

`salvation_divine_communication_of_sufficiency_and_attribution C S D L hSufficiency hAttribution`

- Hipóteses: `hSufficiency : SalvationContentSufficiency C (ScripturallyExpressed S L)` e `hAttribution : ScripturalAffirmationsAreDivine S D`.
- Conclusão: `SalvationDivineCommunication C S D L`.
- Método: obter a afirmação pela suficiência e aplicar A à mesma testemunha.

A universal é uma condição suficiente adicional nessa ponte, não parte da definição de CD mínima. S1 isolada não fornece atribuição divina; CD mínima não fornece A para outras afirmações.

### 4.4. Consequência semântica, com B separada

`necessary_teaching_holds_of_divine_truthfulness C S D L hCommunication hTruthfulness hMeaning t hNecessary`

- `hCommunication : SalvationDivineCommunication C S D L`.
- `hTruthfulness : DivineTruthfulness S D`, a premissa B já existente.
- `hMeaning : ∀ c t, L.expresses c t → S.meaning c → C.meaning t`.
- `hNecessary : C.necessaryForSalvation t`.
- Conclusão: `C.meaning t`.

O resultado aplica B à testemunha divina e transporta seu significado pela ponte fornecida. A direção semântica acima basta; não se exige igualdade ou bicondicional entre significados. Nem B nem `hMeaning` serão campos de CD mínima ou de `ScripturalTeachingLink`. Este uso condicional de B não a classifica como doutrina comum nem aprova inerrância.

## 5. Controles semânticos exigidos

Controles implementados em `tests/SharedDivineCommunication.lean`. Cada impossibilidade importante terá contramodelo construtivo, e não apenas uma tentativa de tática que falhou.

| Controle | Dado / quando | Resultado esperado |
|---|---|---|
| Aplicação positiva | Ensino necessário e CD fornecida | Obter uma testemunha com as três condições sobre o mesmo identificador |
| Testemunhas por conteúdo | Dois ensinos necessários com afirmações distintas | A lei vale sem uma única afirmação comum; não impõe unicidade |
| Testemunha incompleta | Falta atribuição escriturística, ligação ou atribuição divina, em três modelos separados | Refutar a lei para o necessário indicado em cada modelo |
| Coincidência exigida | Uma afirmação satisfaz atribuição escriturística e ligação; outra satisfaz atribuição divina, sem completar a tripla | Duas existências separadas não fornecem CD |
| Objetos sem lei | Contextos e relações existem, com necessário sem testemunha | Não inferir CD da mera construção dos dados |
| S1 determinada | CD fornecida | Derivar S1 para `ScripturallyExpressed S L` e aplicar os resultados existentes |
| S1 sem atribuição | S1 para `ScripturallyExpressed S L`, mas nenhuma afirmação divina | S1 vale e CD falha |
| S1 com outro fundamento | Suficiência para predicado fornecido, sem afirmação ligada | Essa S1 não fornece a testemunha exigida pela ponte |
| Ponte com A | S1 para o fundamento correto e A fornecidas | Construir CD sem exigir B |
| A não é consequência | Necessário comunicado, mais uma afirmação escriturística fora de sua testemunha que não é divina | CD vale e A universal falha |
| Veracidade indispensável | CD e ponte de significado fornecidas, com significado do necessário falso e B ausente | Refutar a conclusão semântica; CD isolada não fornece verdade |
| Ponte semântica indispensável | CD e B fornecidas, com significado da afirmação verdadeiro e do ensino falso | B não transporta automaticamente verdade para o ensino |
| Uso condicional de B | CD, B e `hMeaning` fornecidas | Derivar o significado do ensino necessário |
| Várias representações | Um ensino tem testemunha válida e outra representação sem atribuição divina | CD não atribui divinamente todas as representações desse ensino |
| Escopo e vacuidade | Nenhum necessário, ou domínio de ensino vazio | A lei pode valer; não extrair existência de ensino, de afirmação ou de testemunha sem hipótese de necessidade |
| Domínio de afirmações vazio | Existe um ensino necessário, sem identificadores de afirmação | Refutar CD; contrastar com a vacuidade anterior |
| Recepção separada | CD válida sem premissa ou dados de compreensão atual | Não fornecer leitor, fé ou salvação efetiva |
| Universos e compatibilidade | Ensinos e afirmações genéricos em universos independentes | Declarações polimórficas e API antiga preservadas |

Nos controles sobre veracidade, a ponte de significado deverá ser realmente fornecida no primeiro contramodelo e B no segundo: assim se verifica cada dependência separadamente. Dados sintéticos são controles lógicos; não classificam um ensinamento real ou uma tradição.

## 6. Imports e compatibilidade

Exportar o futuro módulo por `TheoLib/Prolegomena.lean`; a raiz `TheoLib.lean` já importa esse agregador. Prolegômenos continuará sem importar perfis, exemplos ou legado. O novo teste deve importar o módulo novo diretamente; um controle de exportação deve conferir também a disponibilidade pelo agregador público.

Preservar todas as assinaturas atuais de `ScriptureModel`, A, B, C1, S1, clareza e perfis. Não substituir registros antigos por aliases ou instanciar seis perfis repetidos. Não alterar a demonstração sem necessidade para o recorte; sua execução integra a regressão.

## 7. Critérios de aceite e validação

1. CD1–CD5 representados pelos quatro elementos de dados/premissa e pelos quatro resultados propostos, com fontes e limites em fichas próprias.
2. Controles da seção 5 verificáveis, incluindo contramodelos das dependências e da coincidência de testemunhas.
3. Os quatro teoremas públicos e os controles novos devem passar em auditoria de ausência de axiomas, conforme o padrão atual. Sem `sorry`, `admit`, axiomas globais ou lógica clássica introduzida sem necessidade.
4. Novo teste incluído explicitamente no workflow, preservando filtros de caminhos. Conferir o workflow localmente, sem consultar o GitHub.
5. Build no WSL de `TheoLib` e `theolib`, os dezenove testes atuais mais o novo arquivo e a demonstração, com avisos como erros. Registrar resultados efetivos, sem antecipar contagens de build ou sucesso.
6. Atualizar documentação de acompanhamento somente com o estado verificado. Commit e push não integram este contrato.

## 8. Plano e limites desta entrega

O [plano de implementação](../../implementation_plan.md) registra a sequência aprovada e executada: controles, módulo, pontes, integração e regressão, seguidos das fichas. O usuário aprovou o contrato e autorizou a execução da sequência; implementação e controles constam das fichas. A revisão de conformidade e os controles formais posteriores correspondem ao escopo de `$squad-quality`.

Passaram no WSL o build de 114 tarefas, os vinte arquivos de testes e a demonstração, com avisos como erros; os 28 controles novos e as 32 auditorias passaram sem dependência de axiomas. A validação integral é registrada nas fichas, sem substituir aprovação interpretativa por prova Lean. A sexta etapa permanece em andamento.
