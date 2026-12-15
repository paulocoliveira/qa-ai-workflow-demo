Read in English: [README.md](README.md)

# QA AI Workflow Demo — versão 4

Demonstração para a talk **Pare de apenas pedir: transforme o seu conhecimento de QA numa ferramenta de IA** (meetup da The Test Tribe Porto, agosto de 2026).

## Fluxo

1. Skill desativada: análise genérica da feature branch.
2. Skill ativada: análise especializada pelo framework CHANGE.

A fonte da skill fica em `skill-source/`, fora do caminho que o OpenCode descobre.
`npm run skill:on` copia a skill para `.opencode/skills/`.
`npm run skill:off` remove a cópia ativa.

## Modelo de branches

As mudanças analisadas não são mais patches locais aplicados com `git apply`.
Cada mudança vive em uma feature branch independente, derivada de `master`:

```text
master
   |
   +-- feature/balance-boundary
   |
   +-- feature/inactive-vip-bypass
   |
   +-- feature/status-contract
```

Cada branch contém apenas uma mudança funcional e um commit.

### A diferença entre `git diff` e `git diff master...HEAD`

- `git diff` mostra apenas alterações **não commitadas** na working tree.
- `git diff master...HEAD` mostra tudo que a feature branch introduziu desde o **ponto de divergência** com `master` (os commits da branch).

A demo usa `master...HEAD` para analisar a branch inteira, não trabalho em andamento.

## Início rápido

```bash
npm run setup
npm run demo:generic
opencode
```

No OpenCode:

```text
Analise esta branch em relação à master e sugira os testes mais importantes. Não altere arquivos.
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

## Dois workflows de revisão

- `/qa-risk-review` — analisa a **feature branch inteira** contra `master` (`git diff master...HEAD`).
- `/qa-local-review` — analisa **mudanças locais ainda não commitadas** (`git diff`).

Ambos usam a mesma skill `qa-risk-reviewer` e o framework CHANGE.

## Prova de reutilização

```bash
npm run demo:change:2
opencode
```

No OpenCode:

```text
/qa-risk-review
```

A ideia é provar:

```text
nova mudança
+
mesma skill
+
mesmo framework CHANGE
=
análise adaptada ao novo contexto
```

Leia também `DEMO-RUNBOOK.md`, `PROJECT-GUIDE.md` e `TROUBLESHOOTING.md`.