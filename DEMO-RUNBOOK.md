# Roteiro operacional

## Preparação única

```bash
npm run setup
```

O setup cria as três feature branches a partir de `master` e volta para `master`.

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

## Rodada 1: genérica

```bash
npm run demo:generic
opencode
```

Prompt:

```text
Analise esta branch em relação à master e sugira os testes mais importantes. Não altere arquivos.
```

Salve a resposta e feche a sessão.

`npm run demo:generic` faz checkout de `feature/balance-boundary`, roda os testes,
mostra o diff `master...HEAD` e deixa a skill desativada.

Não há alterações locais: a working tree fica limpa.

## Rodada 2: especializada

Feche a sessão anterior.

```bash
npm run demo:skill
opencode
```

Comando:

```text
/qa-risk-review
```

`npm run demo:skill` não troca de branch. Ele apenas ativa a skill, confirma que
não estamos em `master` e mostra o diff da branch atual contra `master`.

`/qa-risk-review` usa `git diff master...HEAD` para analisar a feature inteira.

## Prova de reutilização

Feche a sessão.

```bash
npm run demo:change:2
opencode
```

Executar novamente:

```text
/qa-risk-review
```

`npm run demo:change:2` faz checkout de `feature/inactive-vip-bypass`.

A ideia da terceira etapa é provar:

```text
nova mudança
+
mesma skill
+
mesmo framework CHANGE
=
análise adaptada ao novo contexto
```

## Voltar a outra mudança

```bash
npm run demo:change:1   # feature/balance-boundary
npm run demo:change:3   # feature/status-contract
```

## Análise de trabalho não commitado

Se quiser analisar mudanças locais ainda não commitadas (não uma feature branch):

```text
/qa-local-review
```

Esse comando usa `git diff -- src/points.js tests/points.test.js`.

## Restaurar tudo

```bash
npm run demo:reset
```

Volta para `master` e desativa a skill. Não descarta alterações locais não commitadas.

## Verificar o ambiente

```bash
npm run verify
```

## Mudança principal da talk

A branch `feature/inactive-vip-bypass` permite que uma conta inativa com role `vip`
transfira pontos. Ela favorece análise de regras, autorização, fraude, auditoria e
impactos indiretos.