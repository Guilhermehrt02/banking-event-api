# ADR 0002 — Resultado de negócio como tipo `sealed`, exceção para erro de programação

- **Status:** Aceito
- **Data:** 2026-12-01
- **Fase:** 1 — Domínio

## Contexto
`Account.debit` pode terminar sem saldo. Isso é um resultado esperado (DE 39 = `51`), não um defeito.
Se saísse como `IllegalArgumentException`, quem chama não o distinguiria de um bug, como moeda errada.

## Decisão
- Resultado de negócio é **valor de retorno**: `sealed interface DebitResult`, com um `record` por caso.
- Erro de programação continua sendo **exceção**: `null` → NPE; valor zero ou outra moeda → IAE.
- `switch` sobre tipo `sealed` **não usa `default`**.
- Para códigos externos (ex.: DE 39 vindo de um host), que são abertos, o padrão deve **recusar**
  ou sinalizar erro, nunca aprovar.

## Alternativas consideradas
- **Exceção de negócio** (`InsufficientFundsException`): diferencia os casos, mas usa exceção como
  fluxo normal e, se unchecked, o compilador não obriga a tratar.
- **`boolean`**: não diz o motivo da recusa.
- **`enum`**: diz o motivo, mas não carrega dados próprios de cada caso.
- **Java 8**: classe abstrata com construtor privado e subclasses aninhadas (ou Visitor); sem `switch` exaustivo.

## Consequências
- ✅ Caso novo quebra a compilação nos `switch` sem `default`. Verificado com um `AccountBlocked`
  temporário: sem `default` não compila; com `default -> "00"` compila e os 10 testes passam.
- ✅ O caminho de recusa é testado como qualquer retorno.
- ⚠️ Quem chama ainda pode ignorar o retorno de `debit`: o `sealed` não impede isso.
- ⚠️ Retornar recusa **não** desfaz a transação; com exceção unchecked, o Spring faria rollback.
  Atenção na Fase 3.
