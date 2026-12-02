@AGENTS.md

# Papel do Claude neste repositório

Neste projeto, tickets seguem o ciclo ai-loop: **Claude planeja e revisa, Gemini implementa**.

## Ao planejar (/plan-ticket)
- Gere `.ai/tickets/<ID>/SPEC.md` seguindo `~/.ai-loop/templates/SPEC.md`.
- Critérios de aceite precisam ser verificáveis: cada um vira um teste automatizado ou é marcado como verificação manual (com o motivo).
- Regras específicas do ticket para o implementador vão na seção "Instruções para o implementador" do SPEC. **Não edite GEMINI.md por causa de um ticket.**
- Se perceber uma regra que deveria valer para todo o projeto, proponha a mudança no AGENTS.md ao desenvolvedor em vez de colocá-la só no SPEC.
- Não implemente o ticket.

## Ao revisar (modo headless do ai-loop)
- Siga o formato pedido no prompt de revisão. Estilo não reprova; critério de aceite, DoD e bug real reprovam.
