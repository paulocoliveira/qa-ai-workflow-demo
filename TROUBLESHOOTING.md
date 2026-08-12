# Solução de problemas

## A resposta genérica ainda parece especializada

```bash
npm run skill:off
npm run skill:status
```

Feche completamente o OpenCode e abra uma sessão nova.

Verifique também skills globais:

```bash
find ~/.config/opencode/skills ~/.claude/skills ~/.agents/skills \
  -name SKILL.md 2>/dev/null
```

## `/qa-risk-review` não aparece

```bash
ls -la .opencode/commands
```

Reabra o OpenCode na raiz do projeto.

## `/qa-local-review` não aparece

```bash
ls -la .opencode/commands
```

Reabra o OpenCode na raiz do projeto.

## A skill não aparece

```bash
npm run skill:on
npm run skill:status
ls -la .opencode/skills/qa-risk-reviewer
```

Depois reabra o OpenCode.

## A feature branch não existe

```bash
npm run branches:setup
git branch --list
```

Se a branch já existe, o script avisa e não recria.

## O checkout falha porque a working tree está suja

```bash
git status --short
```

Faça commit ou stash das suas alterações antes de trocar de branch.
Os scripts da demo não descartam alterações locais automaticamente.

## Testes não executam

```bash
node --version
```

Use Node.js 18 ou superior.