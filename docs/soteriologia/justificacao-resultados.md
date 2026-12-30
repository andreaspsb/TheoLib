# Justificação — resultados do recorte comum

O usuário aprovou a [formulação, o sentido receptivo da fé e os limites](revisao-justificacao.md). Aprovou em seguida o [contrato](../specs/justificacao/spec.md), incluindo a continuidade com a Expiação e as condições confessionais. Recorte concluído localmente na main.

## Resultados e continuidade

O [módulo bíblico](../../TheoLib/Scripture/Justification.lean) registra Rm 3.21–28, Rm 5.1,8–9 e Gl 2.15–16,20–21. `justification_claim_holds` recupera cada leitura sob premissas explícitas. A atribuição de uma passagem e a verdade de sua interpretação são independentes.

No [módulo de domínio](../../TheoLib/Soteriology/Justification.lean), `justification_of_atonement_and_faith` usa a confissão da Expiação, as três leituras, a ponte, a condição de pecador, a confiança pessoal em Cristo e a condição adicional do modelo. A ponte interpreta o fundamento, a recepção sem mérito e a aplicação da graça. A prova registra os três resultados para a pessoa indicada. Deus é o agente fixo do predicado de justificação graciosa.

`atonement_and_justification_of_scripture` aplica [`atonement_confession_of_scripture`](../../TheoLib/Soteriology/Atonement.lean) ao estado de morte, às leituras de João, Paulo e Hebreus e à ponte da Expiação. Usa essa conclusão na prova individual. As duas pontes identificam o mesmo Cristo e o instante comum indexa sua morte. O momento de recepção continua aberto.

## Evidências dos controles

Os [testes semânticos](../../tests/Justification.lean) cobrem os sete grupos do contrato.

1. `continuity` reúne as confissões. `not_everyone` exibe dois pecadores com resultados distintos no mesmo modelo e refuta a generalização para todos.
2. `without_application` preserva Expiação, fé, fundamento, recepção e ausência de mérito com a justificação falsa. `without_ground` e `without_reception` retiram cada regra separadamente. No último caso há confiança, mas falta a recepção do benefício.
3. `without_romans_three`, `without_romans_five` e `without_galatians` preservam as demais leituras e exibem uma afirmação atribuída cujo sentido falha em cada modelo sintético.
4. `wrong_object` muda o destinatário da confiança. `wrong_subject` retira a igualdade pessoal mantendo as regras. `wrong_moment` conserva a morte e o fundamento apenas no instante original e refuta a confissão no outro.
5. `purpose_without_cross` mantém o estado de morte, a finalidade, a fé e a condição adicional. A ausência da cruz impede obter a Expiação e o modelo refuta a conclusão individual.
6. `repentance_comparison` compara a exigência de arrependimento com a condição trivial mantendo a Expiação e a confiança do crente.
7. `merit_excluded` extrai a negação do mérito. `not_everyone` demonstra também o limite individual.

## Pergunta comparativa e alcance

A recepção pela fé obriga todos os perfis a dispensar o arrependimento? Com a condição adicional de arrependimento, o exemplo comum aos textos batista e pentecostal demonstra a conclusão quando o crente se arrepende. Na testemunha em que ele não se arrepende, a justificação é falsa e a ponte condicionada continua válida. Ao substituir a condição por verdadeira, a mesma regra de aplicação deixa de valer nesse modelo. O exemplo positivo sem exigência adicional precisa de uma aplicação que conceda a graça ao crente.

Isso demonstra a dependência da hipótese de aplicação. A omissão de uma condição impede usar o teorema e por si só não prova a negação da justificação. Os exemplos representam apenas a condição estudada. A revisão de cada instância deve verificar que o predicado adicional descreve condições reais de recepção e evita circularidade. Permanecem abertas a comparação da imputação em Augsburgo e Westminster, a relação com o perdão, a ordem da regeneração e o alcance da Expiação.

## Validação no WSL

- Build dirigido de TheoLib.Scripture.Justification e TheoLib.Soteriology.Justification com --wfail, seguido de build integral de TheoLib e theolib com a mesma opção. Demonstração executada com sucesso.
- Passaram os 79 arquivos Lean de testes com -DwarningAsError=true. A validação abrangeu os três arquivos de Justificação, a regressão da Expiação e os outros 75 testes. Após correções de tipos nas testemunhas do teste semântico, a versão final passou.
- As 30 auditorias novas confirmaram ausência de dependências de axiomas nos três resultados públicos, nas 26 provas nomeadas do teste semântico e na leitura isolada. Os testes de [fronteira bíblica](../../tests/JustificationScriptureImports.lean) e [importação do domínio](../../tests/JustificationImports.lean) verificaram a API e a ausência dos nomes externos selecionados.
- Agregadores e workflow atualizados. Validação local, sem consulta à CI remota.
