---
description: Prepara o repositório atual para o ai-loop (AGENTS.md, CLAUDE.md, GEMINI.md, .ai/gate.sh)
argument-hint: firmware | django | react | generic
allowed-tools: Bash(~/.ai-loop/bin/ai-loop:*)
---
1. Rode `~/.ai-loop/bin/ai-loop init --stack $ARGUMENTS` e mostre a saída.
2. Explore o repositório e preencha o `AGENTS.md` (contexto, comandos, estrutura, convenções). Se o projeto já tinha CLAUDE.md, mova as regras gerais dele para o AGENTS.md e deixe no CLAUDE.md só o `@AGENTS.md` e o papel do Claude.
3. Ajuste `.ai/gate.sh` aos comandos reais do projeto e rode uma vez para confirmar que passa no estado atual.
4. Mostre o que mudou e o resultado do gate.
