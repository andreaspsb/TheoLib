# Contrato aprovado: limite à imposição de exigências meramente humanas

Data: 12 de dezembro de 2026.

**Estado em 12/12/2026:** o usuário aprovou explicitamente a formulação mínima, as seis pontes interpretativas, o complemento de Augsburgo XXVIII e este contrato, autorizando a implementação. A conferência das fontes registrada na [consolidação](../../perfis/escritura/consolidacao-limites-imposicao-seis-familias.md) é reaproveitada. Implementação concluída e validada no WSL; resultados nas [fichas](../../prolegomenos/limites-imposicao-compartilhados-resultados.md). Sem consulta ao GitHub.

## 1. Escopo

Representar a formulação aprovada: **“Não se devem impor exigências religiosas meramente humanas como condições necessárias à salvação.”** A consolidação define o sentido de “meramente humanas” e os limites dos domínios confessionais. Suas conferências são reaproveitadas, sem nova consulta às fontes.

O contrato não representa a lei de todos os ensinamentos sem fundamento, liberdade de consciência completa, condições de acesso a funções eclesiais ou avaliação do estado espiritual de pessoas. Uma exigência de ordem comunitária não se torna automaticamente exigência salvífica.

## 2. Decisão de representação

Reutilizar `Prolegomena.SalvationTeachingContext`. Cada identificador candidato pode representar um ensino ou a proposição que exige uma observância. Não se identifica silenciosamente uma prática com uma proposição: a representação precisa de interpretação documentada em aplicações concretas.

Receber três predicados independentes sobre `C.Teaching`:

- `merelyHuman`: classificação fornecida de exigência religiosa instituída por autoridade humana sem fundamento na Palavra. Não significa toda expressão em linguagem humana nem ausência de registro.
- `forbidsAsNecessary`: proibição normativa de apresentar o candidato como necessário à salvação.
- `imposesAsNecessary`: prática fornecida de apresentar o candidato desse modo.

Usar predicados evita duplicar a estrutura de norma já disponível em `Profiles.Salvation`. A norma antiga pode fornecer sua projeção `N.forbidsAsNecessary` diretamente. Nenhum tipo existente será movido ou substituído; construtores, projeções, recursores e resultados antigos permanecem intactos.

O nome `merelyHuman` expressa a interpretação pretendida, mas sua construção não certifica a classificação documental. O modelo não fornecerá automaticamente negação de fundamento, falsidade ou não necessidade a partir desse predicado. A relação com um fundamento específico será hipótese adicional na ponte dos perfis.

## 3. Lei aprovada

Módulo implementado `TheoLib/Prolegomena/SalvationImposition.lean`, importando somente `TheoLib.Prolegomena.Sufficiency`, no namespace `TheoLib.Prolegomena`:

```lean
universe u

structure HumanSalvationImpositionLimit (C : SalvationTeachingContext.{u})
    (merelyHuman forbidsAsNecessary : C.Teaching → Prop) : Prop where
  forbidsHuman : ∀ t, merelyHuman t → forbidsAsNecessary t
```

Assinatura implementada e compilada no WSL. O registro é fornecido explicitamente, sem axioma global ou instância padrão. Não usa `C.necessaryForSalvation` para autorizar imposição e não identifica esse campo com uma prática eclesial.

## 4. Quatro resultados

Os três primeiros ficam em Prolegômenos, com argumentos comuns explícitos `C`, os predicados e as hipóteses.

| Resultado | Hipóteses | Conclusão |
|---|---|---|
| `forbidden_as_necessary_of_human_requirement` | `hLimit : HumanSalvationImpositionLimit C H F`, `t`, `hHuman : H t` | `F t` |
| `not_imposed_as_necessary_of_human_requirement` | As anteriores, `imposes : C.Teaching → Prop` e `hConforms : ∀ t, F t → ¬ imposes t` | `¬ imposes t` |
| `human_imposition_limit_of_class_inclusion` | `hLimit : HumanSalvationImpositionLimit C source F` e `hInclusion : ∀ t, target t → source t` | `HumanSalvationImpositionLimit C target F` |

O transporte restringe a classe coberta pela lei, não a amplia. A proibição de uma classe não fornece uma proibição universal ou de uma classe maior.

O quarto resultado fica no módulo `TheoLib/Profiles/Comparison/SalvationImposition.lean`, importando o módulo novo e `TheoLib.Profiles.Salvation`:

`human_imposition_limit_of_unsupported C supported N H hBroad hNoGrounding`

- `C` é o contexto canônico, compatível com o alias já existente nos perfis.
- `N : Profiles.Salvation.SalvationImpositionNorm C`.
- `hBroad : Profiles.Salvation.SalvationImpositionLimit C supported N`.
- `hNoGrounding : ∀ t, H t → ¬ supported t`.
- Conclusão: `Prolegomena.HumanSalvationImpositionLimit C H N.forbidsAsNecessary`.

A prova aplica a lei antiga à negação de fundamento recebida. Não fornece a lei ampla a partir da mínima, não identifica `H` com `¬ supported` e não decide as relações entre leitura/prova e revelação/estabelecimento.

`Profiles.Salvation.ConformsToSalvationImpositionNorm C N imposes` já tem a forma da hipótese de conformidade recebida pelo segundo resultado. Sua reutilização não requer conversão de dados ou alteração da definição.

## 5. Controles exigidos

Controles em `tests/SharedSalvationImposition.lean` importando diretamente o módulo novo. Acrescentar os controles de ponte ao arquivo existente `tests/SalvationImposition.lean`, que já cobre os perfis.

| Grupo | Critério de aceite |
|---|---|
| Aplicação positiva | Candidato classificado e lei fornecida produzem proibição; com conformidade, produzem não-imposição efetiva |
| Dados não fornecem lei | Exibir classificação positiva com norma que não proíbe o candidato, refutando o registro; construir predicados não cria a lei |
| Conformidade indispensável | Lei e proibição podem valer enquanto uma prática impõe o candidato; refutar conformidade, sem concluir obediência da norma sozinha |
| Classificação explícita | Um candidato fora de `H` pode não ser proibido; a lei não completa uma classificação, não infere `H` de sua conclusão e não fornece a lei ampla |
| Fundamento distinto | Suficiência, verdade ou necessidade fornecidas não geram a proibição sem uma hipótese normativa. Dados de classificação não certificam sua relação com um predicado de fundamento |
| Sem autorização pelo converso | Candidato fundamentado ou não proibido não recebe automaticamente necessidade ou autorização positiva para imposição |
| Transporte | Verificar inclusão na direção `target → source`; refutar a extensão inversa para classe maior e não importar equivalência implícita |
| Ponte de perfis | Lei ampla e `H → ¬ supported` fornecidas produzem a lei mínima; sem a inclusão, a ponte pode falhar. Instanciar ao menos os fundamentos dos Artigos e da EUB sem identificá-los |
| Limite não equivale à lei ampla | Exibir lei mínima válida com candidato fora de `H`, sem fundamento e não proibido, refutando o registro amplo |
| Falta de evidência | Os teoremas recebem provas positivas de classificação ou negação de fundamento, nunca resultados de busca. Nos perfis, excluir apenas uma de duas vias alternativas não demonstra ausência de fundamento |
| Vacuidade | Classe vazia ou domínio vazio permitem lei sem casos; conservar teste positivo não vazio e não extrair existência de candidato ou observância |
| Compatibilidade | Preservar API antiga, incluindo construtores e projeções; contextos genéricos; import direto sem perfis, exemplos ou legado; ponte apenas em perfis |

Os testes representam limites lógicos dos dados, não classificações teológicas de requisitos reais. Não haverá um predicado que afirme que toda interpretação humana é meramente humana no sentido da candidata.

## 6. Integração e validação exigidas

Exportar o módulo comum pelo agregador de Prolegômenos e a ponte pelo agregador de perfis. Não alterar os três perfis atuais, suas vias de fundamento ou os dois resultados genéricos existentes. A forma `HumanSalvationImpositionLimit` é nova e distinta da lei ampla; não será um alias dela.

Incluir o novo teste no workflow conservando filtros. Rodar no WSL build de `TheoLib` e `theolib`, os 22 arquivos de testes atuais com as extensões da ponte e o novo arquivo, além da demonstração, com avisos como erros. Auditar os quatro resultados públicos e os controles novos sem dependência de axiomas; sem `sorry`, `admit` ou premissas teológicas globais.

Publicar fichas com referências à consolidação, classe coberta, ponte de fundamento, hipóteses normativas e validação real. Atualizar tema, plano e índice; outros documentos somente se seu estado mudar efetivamente.

## 7. Estado e continuidade

O [plano de implementação](../../implementation_plan.md) registra a sequência aprovada. A formulação documental, as pontes, o complemento e este contrato receberam aprovação explícita conjunta em 12/12/2026; a implementação foi autorizada nessa mesma resposta. A revisão de conformidade posterior corresponde ao escopo de `$squad-quality`.

A implementação e a validação efetiva constam das [fichas](../../prolegomenos/limites-imposicao-compartilhados-resultados.md). Sem commit, push ou consulta ao GitHub. A sexta etapa permanece em andamento.
