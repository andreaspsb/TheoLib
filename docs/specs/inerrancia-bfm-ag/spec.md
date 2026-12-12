# Contrato aprovado: veracidade nos perfis BFM I e AG 2015

Data: 12 de dezembro de 2026.

**Estado em 12/12/2026:** o usuário aprovou as formulações operacionais, os alcances e este contrato após seu desenho, autorizando a implementação. Código e controles implementados e validados no WSL; resultados nas [fichas](../../perfis/escritura/inerrancia-bfm-ag-resultados.md). A [consolidação](../../perfis/escritura/consolidacao-inerrancia-bfm-ag.md) conserva as fontes e os limites. Não há definição técnica comum adicional das seis famílias ou consulta ao GitHub.

## 1. Escopo documental

Receber as duas formulações operacionais propostas: verdade do conteúdo afirmado pela Escritura no alcance da BFM I; verdade do que os escritos originais pretendem afirmar no recorte AG 2015. O transporte para outra representação é uma ponte lógica condicionada; sua aplicação à BFM não será atribuída como cláusula textual do artigo I.

A revisão e a consolidação mantêm fontes, edições, conferência de 12/12/2026, distinções e pendências das seis famílias. Essa evidência é reaproveitada, sem nova consulta direta. Este contrato não estabelece definição técnica comum de inerrância/infalibilidade ou equivalência de BFM e AG.

O recorte é assertivo: não formaliza toda a doutrina de inspiração, confiabilidade textual, gêneros, autoridade, precisão ou transmissão. Não fornece autógrafos, uma edição crítica ou certificação de traduções. `ScriptureTruthfulness` conserva seu significado e sua API.

## 2. Dois perfis com alcances próprios

### 2.1 BFM 2000 I

Arquivo `TheoLib/Profiles/Bfm2000/Scripture.lean`, importando apenas `TheoLib.Core.Scripture`:

```lean
namespace TheoLib.Profiles.Bfm2000

universe u

structure ScriptureVeracity (S : ScriptureModel.{u}) : Prop where
  truthfulness : ScriptureTruthfulness S

end TheoLib.Profiles.Bfm2000
```

Esse registro empacota a premissa do perfil para um modelo identificado. Não redefine a veracidade genérica ou cria instância para qualquer modelo; sua projeção reutiliza diretamente `affirmed_claim_holds`. Não acrescentar um teorema público apenas para repetir essa projeção/aplicação.

A atribuição e os significados de `S` precisam representar o domínio escriturístico documentado. O perfil não afirma que uma cópia ou tradução arbitrária pertença a esse domínio, nem que toda frase citada pelo texto seja endossada. Não adicionar uma cláusula de originais à BFM por simetria com AG.

### 2.2 AG 2015: textos e classificação de original

Arquivo `TheoLib/Profiles/Ag2015/Scripture.lean`, importando apenas `TheoLib.Core.Scripture`:

```lean
namespace TheoLib.Profiles.Ag2015

universe u v

structure OriginalScriptureContext where
  Text : Type u
  scripture : Text → ScriptureModel.{v}
  isOriginal : Text → Prop

structure OriginalScriptureVeracity (C : OriginalScriptureContext.{u, v}) : Prop where
  originalsTruthful : ∀ text, C.isOriginal text →
    ScriptureTruthfulness (C.scripture text)

end TheoLib.Profiles.Ag2015
```

Assinaturas aprovadas, implementadas nos módulos indicados. `isOriginal` é juízo fornecido que requer justificação documental; nome ou valor do predicado não autentica um manuscrito. Cada texto pode ter domínio próprio de afirmações. Não há existência global de texto original ou identificação automática entre seus candidatos.

Único resultado público específico do perfil:

`original_scripture_truthfulness C hProfile text hOriginal`

Recebe `hProfile : OriginalScriptureVeracity C`, um texto e `hOriginal : C.isOriginal text`; conclui `ScriptureTruthfulness (C.scripture text)`.

Esse recorte da inerrância estrita não afirma que só originais possam comunicar verdade. Para um texto de destino não classificado como original, a aplicação poderá receber a ponte genérica abaixo, com suas hipóteses. Isso não classifica o destino como original nem deriva fidelidade de sua verdade.

## 3. Transporte genérico entre representações

Arquivo `TheoLib/Prolegomena/ScriptureRepresentation.lean`, importando apenas `TheoLib.Core.Scripture`, no namespace `TheoLib.Prolegomena`. A separação permite reutilização sem importar perfis.

Receber modelos `S : ScriptureModel.{u}` e `T : ScriptureModel.{v}`, com universos independentes, e relação:

```lean
corresponds : T.Claim → S.Claim → Prop
```

Não criar outro contexto que apenas empacote essa relação. Os vínculos são dados interpretativos: não são deduzidos de igualdade de identificadores, de proposições equivalentes ou da sinceridade de um leitor.

Duas condições independentes:

```lean
hCoverage : ∀ t, T.affirmed t →
  ∃ s, S.affirmed s ∧ corresponds t s

hMeaning : ∀ t s, T.affirmed t → S.affirmed s → corresponds t s →
  S.meaning s → T.meaning t
```

A cobertura fornece origem afirmada para cada afirmação de destino. A condição semântica fornece a direção suficiente de transporte. Nenhuma condição autentica sua própria adequação documental. A expressão “fidelidade” não será definida como sinônimo de mera implicação lógica ou de vínculo nominal; a aplicação precisa justificar a relação e a direção semântica.

Não se exige bicondicional sem necessidade: a ponte proposta usa `origem → destino`. Essa condição é suficiente para o resultado, não descrição completa de toda tradução fiel. Uma equivalência não prova proveniência; uma correspondência não prova adequação dos significados.

### 3.1 Aplicação pontual

`represented_scriptural_claim_holds S T corresponds hSource hMeaning t s ht hs hLink`

Argumentos explícitos:

- `hSource : ScriptureTruthfulness S`.
- `hMeaning` como acima.
- `t : T.Claim`, `s : S.Claim`.
- `ht : T.affirmed t`, `hs : S.affirmed s`, `hLink : corresponds t s`.
- Conclusão: `T.meaning t`.

A prova aplica veracidade à afirmação de origem e transporta seu significado. Não exige cobertura global para concluir esse caso e não prova que todos os casos do destino estejam representados.

### 3.2 Veracidade do destino sob cobertura

`scripture_truthfulness_of_representation S T corresponds hSource hCoverage hMeaning`

Com veracidade de origem e as duas condições, concluir `ScriptureTruthfulness T`. O resultado obtém uma testemunha por afirmação de destino e aplica o resultado pontual. Não exige identidade entre os catálogos, funcionalidade ou unicidade da correspondência.

Nos testes e nas fichas, aplicar esses mesmos resultados à projeção BFM e ao original selecionado sob o perfil AG. Não criar wrappers públicos de transporte idênticos apenas para reproduzir os nomes das fontes.

## 4. Arquivos, exportações e compatibilidade

| Arquivo | Responsabilidade |
|---|---|
| `Prolegomena/ScriptureRepresentation.lean` | Relação recebida, duas condições como argumentos e dois resultados genéricos; sem dependência de perfis |
| `Profiles/Bfm2000/Scripture.lean` | Premissa parcial de perfil em modelo identificado; sem cláusula textual adicionada sobre traduções |
| `Profiles/Ag2015/Scripture.lean` | Contexto de textos, originalidade recebida, premissa restrita e seleção de veracidade de um original |
| `tests/ScriptureRepresentation.lean` | Teste direto da ponte, controles de independência e fronteiras de importação |
| `tests/ConfessionalProfiles.lean` | Acrescentar controles dos novos perfis e aplicações da ponte, importando o módulo genérico explicitamente |

Exportar a ponte pelo agregador de Prolegômenos e os perfis pelo agregador de perfis; conferir entradas públicas e de conveniência. Não mover ou modificar declarações existentes de Core, A/B, autoridade, suficiências, clareza, comunicação, verdade mínima, imposição, cânon, batismo ou exemplos. Não importar exemplos ou legado pelas entradas atuais.

São três resultados novos: dois genéricos e um de seleção AG. Os três registros têm papéis distintos; não há nova lei global ou alias público `Inerrancy`/`Infallibility` que imponha uma definição comum.

## 5. Controles exigidos

| Grupo | Critério de aceite |
|---|---|
| Ponte positiva não vazia | Origem e destino distintos, afirmações efetivas e correspondência fornecida; provar caso pontual e veracidade global com cobertura |
| Aplicação pontual não é global | Uma afirmação representada pode ser verdadeira enquanto outra, afirmada no destino sem cobertura, tenha significado falso |
| Cobertura indispensável | Veracidade de origem e condição semântica podem valer com vínculos vazios e destino falso; refutar cobertura/veracidade do destino |
| Condição semântica indispensável | Fonte verdadeira, atribuições, vínculo e cobertura positivos coexistem com destino falso; refutar a condição de transporte |
| Direção semântica | A direção `destino → origem` pode valer no mesmo caso sem produzir verdade do destino |
| Veracidade de origem indispensável | Cobertura e direção semântica podem valer com fonte e destino falsos; refutar a lei de origem e a conclusão global |
| Atribuição de origem | Relato verdadeiro de fala falsa não permite endossar a fala; candidato não afirmado não satisfaz a cobertura de origem, mesmo se o vínculo for dado |
| Relação e significado separados | Mesmo valor proposicional não fornece correspondência; condição semântica pode valer por vacuidade sem origem representada. Não confundir validade lógica com autenticidade documental |
| Perfil BFM | Modelo não vazio sob premissa do perfil; usar sua projeção na API antiga e na ponte adicional. Importar/rotular modelo não produz a premissa ou o transporte |
| Perfil AG | Texto original classificado e premissa fornecida produzem lei de verdade; texto não original não recebe essa lei automaticamente. Um destino sob cobertura e transporte pode ser verdadeiro sem ser original |
| Classificação não é prova | Dados de originalidade com original falso refutam o perfil. Nome do identificador ou classificação positiva não demonstra veracidade |
| Alcances preservados | O perfil AG não fornece lei para todo texto; a BFM não recebe uma cláusula automática de autógrafos. Contramodelos da ponte não serão descritos como oposição confessional |
| Vacuidade | Domínio vazio, ausência de afirmações ou ausência de originais podem satisfazer leis sem casos; conservar aplicações positivas e não extrair existência de original |
| Correspondência múltipla | Cobertura não exige unicidade, funções totais entre catálogos ou igualdade de tipos; não inferir equivalência pelo transporte unilateral |
| Compatibilidade | Universos independentes; entradas públicas; import direto genérico sem perfis, autoridade, exemplos ou legado; APIs anteriores preservadas |

Auditar os três resultados e todas as declarações novas de controle com asserções de ausência de axiomas. Sem axiomas teológicos globais, `sorry` ou `admit`. Os modelos sintéticos não serão apresentados como exemplares de erro da Bíblia real, juízo sobre uma tradução específica ou refutação das fontes confessionais.

## 6. Validação e entrega aprovadas

1. Criar os controles da nova API e confirmar sua ausência antes da implementação, distinguindo falta de declaração de erro de ambiente.
2. Implementar os três módulos, os três resultados e as exportações; completar os controles de perfil no arquivo existente, sem alterar seus testes antigos.
3. Acrescentar o novo teste ao workflow conservando filtros. A suíte prevista contém os 25 arquivos atuais mais um: **26 arquivos**.
4. Executar no WSL build de `TheoLib` e `theolib`, teste novo, arquivo de perfis alterado e os demais testes; rodar a demonstração. Usar `--wfail` e `-DwarningAsError=true`, conforme o padrão do projeto.
5. Publicar `docs/perfis/escritura/inerrancia-bfm-ag-resultados.md` com fonte por referência, alcances, hipóteses e validação real. Conferir links e atualizar tema/plano/índice; não repetir verificações aprovadas sem mudança relevante.

Sem dependências ou toolchain novos. Sem consulta ao GitHub; commit e push dependem de solicitação própria. O [plano de implementação](../../implementation_plan.md) registra a sequência aprovada.

## 7. Estado para decisão

O usuário aprovou primeiro o recorte comparativo e posteriormente as duas formulações operacionais, o alcance do transporte condicionado e este contrato, autorizando implementação. A distinção entre BFM, AG e as demais famílias foi preservada.

Os apoios e pendências luteranos, reformados, anglicanos e metodistas permanecem na consolidação das seis famílias. Este contrato não os representa por dois perfis nem aprova os usos complementares que continuaram pendentes. A implementação e a validação efetiva constam das [fichas](../../perfis/escritura/inerrancia-bfm-ag-resultados.md). Sem commit, push ou consulta ao GitHub nesta entrega. A sexta etapa permanece em andamento.
