---
description: Planeja um ticket e gera o SPEC.md para o ai-loop (não implementa)
argument-hint: <ID> <descrição do ticket>
---
Ticket: $ARGUMENTS

O primeiro termo acima é o ID do ticket; o resto é a descrição.

1. Leia `~/.ai-loop/templates/SPEC.md`. Explore o repositório só o necessário para planejar bem.
2. Se algo essencial estiver ambíguo, me pergunte antes de escrever (no máximo 3 perguntas).
3. Escreva `.ai/tickets/<ID>/SPEC.md` seguindo o template. Cada critério de aceite deve ser verificável por teste automatizado ou marcado como manual com o motivo.
4. Regras específicas para o implementador vão em "Instruções para o implementador". Não altere GEMINI.md. Se uma regra deveria valer para o projeto todo, sugira a mudança no AGENTS.md separadamente.
5. Mostre um resumo do plano e a tabela de critérios de aceite e pergunte se aprovo. Não implemente nada.

Quando eu aprovar, lembre que o próximo passo é `/ticket <ID>`.
