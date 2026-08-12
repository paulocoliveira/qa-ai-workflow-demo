# Textos da demonstração

## Sem skill (feature branch inteira)

```text
Analise esta branch em relação à master e sugira os testes mais importantes. Não altere arquivos.
```

## Com skill — feature branch

```text
/qa-risk-review
```

Analisa a feature branch inteira contra `master` (`git diff master...HEAD`).

## Com skill — mudanças locais

```text
/qa-local-review
```

Analisa alterações ainda não commitadas (`git diff`).

## Comparação

- separa fatos de suposições?
- identifica perguntas em aberto?
- prioriza riscos?
- limita testes?
- diz o que não testar?
- define evidência?
- recomenda profundidade de regressão?