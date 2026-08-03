# Roteiro operacional

## Preparação única

```bash
npm run setup
```

## Rodada 1: genérica

```bash
npm run demo:generic
opencode
```

Prompt:

```text
Analise o git diff atual e sugira testes. Não altere arquivos.
```

Salve a resposta e feche a sessão.

## Rodada 2: especializada

```bash
npm run demo:skill
opencode
```

Comando:

```text
/qa-risk-review
```

## Restaurar tudo

```bash
npm run demo:reset
```

## Verificar o ambiente

```bash
npm run verify
```

## Mudança principal da talk

A mudança 2 permite que uma conta inativa com role `vip` transfira pontos. Ela favorece análise de regras, autorização, fraude, auditoria e impactos indiretos.
