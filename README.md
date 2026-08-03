# QA AI Workflow Demo — versão 4

Demonstração para a talk **Pare de apenas pedir: transforme o seu conhecimento de QA numa ferramenta de IA**.

## Fluxo

1. Skill desativada: análise genérica.
2. Skill ativada: análise especializada pelo framework CHANGE.

A fonte da skill fica em `skill-source/`, fora do caminho que o OpenCode descobre.
`npm run skill:on` copia a skill para `.opencode/skills/`.
`npm run skill:off` remove a cópia ativa.

## Início rápido

```bash
npm run setup
npm run demo:generic
opencode
```

No OpenCode:

```text
Analise o git diff atual e sugira testes. Não altere arquivos.
```

Feche o OpenCode:

```bash
npm run demo:skill
opencode
```

No OpenCode:

```text
/qa-risk-review
```

Leia também `DEMO-RUNBOOK.md`, `PROJECT-GUIDE.md` e `TROUBLESHOOTING.md`.


## Alteração da versão 4

`npm run demo:generic` agora aplica a mudança 1 (`<` para `<=`).
