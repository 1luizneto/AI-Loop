---
description: Roda o ciclo automático implementador (agy) → gate → revisão do Claude para um ticket já planejado
argument-hint: <ID> [--max-iter N]
allowed-tools: Bash(~/.ai-loop/bin/ai-loop:*), Bash(ai-loop:*), Read(.ai/tickets/**)
---
Rode `~/.ai-loop/bin/ai-loop run $ARGUMENTS` no terminal, **em background** (o ciclo pode levar mais de 10 minutos), e espere terminar.

Regras para economizar tokens:
- Não leia nada em `.ai/runs/`, não leia o diff e não acompanhe a saída intermediária.
- Quando o comando terminar, mostre só as linhas `[ai-loop]` da saída final e o conteúdo de `.ai/tickets/<ID>/REVIEW.md`.
- Se o resultado for APROVADO_COM_PENDENCIAS_MANUAIS, destaque a lista de pendências manuais.
- Se não concluiu, resuma em 2–3 linhas o motivo da última reprovação e pergunte como quero seguir. Não tente corrigir por conta própria.
