# Conteúdo do projeto

- `src/points.js`: sistema em memória de transferência de pontos.
- `tests/points.test.js`: três testes com `node:test`.
- `changes/`: três patches Git, usados apenas por `npm run branches:setup` para criar as feature branches. Não são aplicados durante a demo.
- `AGENTS.md`: apenas contexto básico, sem o método especializado.
- `skill-source/qa-risk-reviewer/SKILL.md`: fonte da skill, não descoberta pelo OpenCode.
- `.opencode/skills/`: destino da cópia ativa (gitignored).
- `.opencode/commands/qa-risk-review.md`: cria `/qa-risk-review` — analisa a feature branch contra `master`.
- `.opencode/commands/qa-local-review.md`: cria `/qa-local-review` — analisa mudanças locais não commitadas.
- `scripts/`: setup, ativação, desativação, checkout de branches, criação de branches e verificação.

## Estrutura de branches

```text
master
   |
   +-- feature/balance-boundary
   |
   +-- feature/inactive-vip-bypass
   |
   +-- feature/status-contract
```

Cada feature branch nasce de `master` e contém apenas uma mudança funcional.

### `git diff` vs `git diff master...HEAD`

- `git diff` — alterações não commitadas na working tree.
- `git diff master...HEAD` — tudo que a feature branch introduziu desde o ponto de divergência com `master`.

## CHANGE

- C — Context
- H — Hidden dependencies
- A — Actors and data
- N — Negative paths
- G — Gravity
- E — Evidence