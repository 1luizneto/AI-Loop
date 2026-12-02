# ai-loop

Ciclo de desenvolvimento híbrido para qualquer stack (firmware, Django, React…):

```
Você + Claude (sessão interativa)          automático (/ticket)
┌──────────────────────────────┐   ┌──────────────────────────────────────────────────┐
│ /plan-ticket → SPEC.md        │──▶│ Gemini implementa → gate.sh → Claude revisa diff │
│ (você aprova o plano)         │   │        ▲                              │           │
└──────────────────────────────┘   │        └──── REPROVADO (≤ max-iter) ◀─┘           │
                                   └──────────────────────────────────────────────────┘
```

- **Claude** planeja (com você) e revisa (headless, só SPEC + IMPL_NOTES + resultado do gate + diff).
- **Gemini** implementa e entrega só código + `IMPL_NOTES.md` curto.
- **Gate** (`.ai/gate.sh`) decide de forma determinística se compila e passa nos testes. Se falhar, volta pro Gemini **sem gastar Claude**.

## Instalação (uma vez, no Mac)

Pré-requisitos: `claude` (Claude Code) e `gemini` (Gemini CLI) instalados e logados, `git`, `python3`.

```bash
cd ai-loop && ./install.sh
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
| `AGENTS.md` | **Fonte única** das regras do projeto e do DoD. Lido pelos dois modelos. |
| `CLAUDE.md` | `@AGENTS.md` + papel do Claude (planejar/revisar). |
| `GEMINI.md` | `@./AGENTS.md` + papel do Gemini (implementar, sem documentação longa, sem commit). |
| `.ai/gate.sh` | Build + testes + lint/análise estática do projeto. |

Regra de ouro: **regra do projeto → AGENTS.md; regra de um ticket → seção "Instruções para o implementador" do SPEC.** O GEMINI.md não muda por ticket.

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
     gemini.log  gate.log  review_input.md  claude.log  review.md
```

## Configuração

| Variável | Padrão | Uso |
|---|---|---|
| `AI_LOOP_GEMINI_CMD` | `gemini --yolo -p` | Ex.: `gemini --yolo -m gemini-2.5-pro -p` |
| `AI_LOOP_CLAUDE_CMD` | `claude -p` | Ex.: `claude -p --model sonnet` para revisar mais barato |
| `AI_LOOP_MAX_DIFF_CHARS` | `60000` | Diff maior que isso é truncado para o revisor |
| `AI_LOOP_STEP_TIMEOUT` | `1800` | Timeout (s) de cada etapa |

## Antes do primeiro uso real

- Confira as flags na sua versão: `claude --help` e `gemini --help` (`-p`, `--yolo`, `-m`). Se mudarem, ajuste as variáveis acima.
- Confira se o seu Gemini CLI resolve o import `@./AGENTS.md` dentro do GEMINI.md. Se não resolver, configure o Gemini para ler `AGENTS.md` como arquivo de contexto (`context.fileName` no `settings.json`) ou cole o conteúdo.
- Rode `bash .ai/gate.sh` no estado atual do repo: ele precisa **passar** antes de qualquer ticket.
- O Gemini roda com `--yolo` (aplica mudanças sem pedir confirmação). Por isso o ciclo sempre trabalha em branch própria e recusa começar com mudanças não commitadas fora do ticket.

## Garantias do orquestrador

- Só o orquestrador commita. O Gemini é instruído a não commitar.
- Se o Gemini alterar SPEC/AGENTS/CLAUDE/GEMINI/gate.sh, o revisor recebe um ALERTA e deve reprovar.
- Revisão fora do formato (sem `VEREDITO:`) conta como reprovação.
- A saída no terminal é mínima: só linhas `[ai-loop]`.
