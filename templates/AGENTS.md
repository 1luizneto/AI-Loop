# Regras do projeto (compartilhadas por Claude e pelo implementador)

> Fonte única das regras. O CLAUDE.md importa este arquivo e o Antigravity CLI (agy) lê ele automaticamente.
> Mudou uma regra? Mude aqui.

## Contexto
- <O que é o projeto, em 2–3 linhas. Ex.: firmware do N-Hub (ESP32), comunicação MQTT com sensores.>

## Stack e comandos
- Build: `<comando>`
- Testes: `<comando>`
- Verificação completa (gate): `bash .ai/gate.sh`

## Estrutura
- `<pasta>/` — <o que fica aqui>

## Convenções de código
- <Ex.: C99, nomes em snake_case, prefixo do módulo nas funções públicas (`mqtt_`, `uart_`).>
- <Ex.: sem alocação dinâmica depois da inicialização.>
- <Ex.: lógica pura separada do acesso a hardware (HAL/drivers atrás de interface) para permitir teste no host.>

## Definition of Done (vale para todo ticket)
- [ ] `bash .ai/gate.sh` passa (build sem warnings, testes, análise estática/lint)
- [ ] Todo critério de aceite tem evidência: teste automatizado ou verificação manual declarada no SPEC
- [ ] Nenhuma mudança fora do escopo do SPEC
- [ ] Nenhum TODO/FIXME novo sem justificativa no IMPL_NOTES
- [ ] Funções e APIs públicas novas com comentário curto no próprio código
- [ ] Nenhum segredo, credencial ou caminho absoluto da máquina no código

## Armadilhas conhecidas
- <Preencha conforme aparecerem. Ex.: "o ADC do F407 precisa de X após trocar de canal".>
