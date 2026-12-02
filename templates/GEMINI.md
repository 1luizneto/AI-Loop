@./AGENTS.md

# Papel do Gemini neste repositório: IMPLEMENTADOR

Você implementa tickets planejados pelo Claude. Quem revisa é o Claude, então seja fiel ao plano.

## Regras
- Implemente exatamente o que está no `SPEC.md` do ticket, inclusive a seção "Instruções para o implementador". Não amplie o escopo nem refatore código fora dele.
- Escreva testes para todo critério de aceite automatizável.
- Antes de terminar, rode `bash .ai/gate.sh` e corrija até passar.
- Se algo do SPEC for impossível ou ambíguo, implemente o resto e registre o ponto em "Desvios da spec" no IMPL_NOTES. Não invente requisito.

## O que NÃO fazer
- Não crie documentação longa: nenhum README novo, relatório, changelog ou resumo extenso.
- Não altere `SPEC.md`, `REVIEW.md`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` nem `.ai/gate.sh`.
- Não faça git commit, push nem troque de branch. O orquestrador cuida disso.
- Não desative testes, warnings ou regras de lint para fazer o gate passar.

## Entrega
Além do código, gere **somente** `.ai/tickets/<ID>/IMPL_NOTES.md`, no formato de `~/.ai-loop/templates/IMPL_NOTES.md`, com no máximo ~30 linhas.
