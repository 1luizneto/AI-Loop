# ai-loop

Ciclo de desenvolvimento híbrido para qualquer stack (firmware, Django, React…):

```
Você + Claude (sessão interativa)          automático (/ticket)
┌──────────────────────────────┐   ┌───────────────────────────────────────────────────┐
│ /plan-ticket → SPEC.md        │──▶│ agy implementa → gate.sh → Claude revisa o diff   │
│ (você aprova o plano)         │   │       ▲                               │           │
└──────────────────────────────┘   │       └──── REPROVADO (≤ max-iter) ◀──┘           │
                                   └───────────────────────────────────────────────────┘
```

- **Claude** planeja (com você) e revisa (headless, só SPEC + IMPL_NOTES + resultado do gate + diff).
- **Implementador**: Antigravity CLI (`agy`) por padrão, que usa a cota da sua assinatura Google AI. Entrega só código + `IMPL_NOTES.md` curto. Dá pra trocar por outra ferramenta (ver Configuração).
- **Gate** (`.ai/gate.sh`) decide de forma determinística se compila e passa nos testes. Se falhar, volta pro implementador **sem gastar Claude**.

## Instalação (uma vez, no Mac)

Pré-requisitos: `claude` (Claude Code) e `agy` (Antigravity CLI) instalados e logados, `git`, `python3`.

> O login do `agy` precisa ser feito uma vez numa sessão interativa (`agy`). O modo headless (`agy -p`) reaproveita essa credencial.

```bash
./install.sh
```

Isso instala o kit em `~/.ai-loop` e os comandos globais `/ai-init`, `/plan-ticket` e `/ticket` em `~/.claude/commands/`. Eles ficam disponíveis em qualquer repositório.

## Em cada repositório (uma vez)

No Claude Code, dentro do repo:

```
/ai-init firmware        # ou django | react | generic
```

Isso cria:

| Arquivo | Papel |
|---|---|
| `AGENTS.md` | **Fonte única** das regras do projeto e do DoD. O CLAUDE.md importa e o `agy` lê automaticamente. |
| `CLAUDE.md` | `@AGENTS.md` + papel do Claude (planejar/revisar). |
| `.ai/gate.sh` | Build + testes + lint/análise estática do projeto. |

As regras fixas do implementador (não ampliar escopo, sem documentação longa, sem commit, sem subagentes paralelos) ficam no kit, em `~/.ai-loop/prompts/implementer_rules.md`, e são injetadas em todo prompt de implementação. Assim valem com qualquer ferramenta.

Regra de ouro: **regra do projeto → AGENTS.md; regra de um ticket → seção "Instruções para o implementador" do SPEC.**

## Por ticket

```
/plan-ticket NHUB-12 adicionar reconexão MQTT com backoff exponencial
   ... conversa, você aprova o SPEC ...
/ticket NHUB-12
```

O `/ticket` roda `ai-loop run` em background, numa branch `ai/<ID>`, com um commit por iteração. No final, a sessão mostra só o veredito e o `REVIEW.md`:

- `APROVADO`: pronto para você revisar e dar merge/squash.
- `APROVADO_COM_PENDENCIAS_MANUAIS`: o automatizável está OK; falta verificar o que precisa de hardware.
- Não concluído (exit 2): a última revisão diz o porquê; você decide o próximo passo.

Também dá pra rodar direto no terminal: `~/.ai-loop/bin/ai-loop run NHUB-12 --max-iter 3`.

## Estrutura gerada no repo

```
.ai/
  gate.sh
  tickets/<ID>/SPEC.md  IMPL_NOTES.md  REVIEW.md   (versionados)
  runs/<ID>/<timestamp>/iter-N/                    (logs, ignorados pelo git)
     impl.log  gate.log  review_input.md  claude.log  review.md
```

## Configuração

| Variável | Padrão | Uso |
|---|---|---|
| `AI_LOOP_IMPL_CMD` | `agy --dangerously-skip-permissions --disable-slash-commands -p` | Implementador. O prompt vai como último argumento. Ex.: acrescente `--model <nome>` ou `--effort medium` antes do `-p` |
| `AI_LOOP_CLAUDE_CMD` | `claude -p` | Revisor. Ex.: `claude -p --model sonnet` para revisar mais barato |
| `AI_LOOP_MAX_DIFF_CHARS` | `60000` | Diff maior que isso é truncado para o revisor |
| `AI_LOOP_STEP_TIMEOUT` | `1800` | Timeout (s) de cada etapa |

Outros implementadores: qualquer CLI que aceite um prompt como último argumento e edite arquivos sozinha. Ex.: Gemini CLI com chave de API paga → `AI_LOOP_IMPL_CMD="gemini --yolo -p"`. (`AI_LOOP_GEMINI_CMD` ainda é aceito como nome antigo.)

> Nota: desde junho/2026 o Gemini CLI não aceita mais login com conta Google pessoal (gratuita, AI Pro ou Ultra). Quem assina AI Pro/Ultra usa a cota pelo Antigravity CLI.

## Antes do primeiro uso real

- Teste o headless: `agy -p "responda só: ok" > /tmp/t.txt 2>&1; echo $?; cat /tmp/t.txt` deve imprimir `0` e `ok`.
- Rode `bash .ai/gate.sh` no estado atual do repo: ele precisa **passar** antes de qualquer ticket.
- O implementador roda com `--dangerously-skip-permissions` (aplica mudanças sem pedir confirmação). Por isso o ciclo sempre trabalha em branch própria e recusa começar com mudanças não commitadas fora do ticket.
- Acompanhe a cota nos primeiros tickets: `agy usage`.

## Garantias do orquestrador

- Só o orquestrador commita. O implementador é instruído a não commitar.
- Se o implementador alterar SPEC/AGENTS/CLAUDE/gate.sh, o revisor recebe um ALERTA e deve reprovar.
- Revisão fora do formato (sem `VEREDITO:`) conta como reprovação.
- A saída no terminal é mínima: só linhas `[ai-loop]`.

## Licença

MIT. Ver [LICENSE](LICENSE).
