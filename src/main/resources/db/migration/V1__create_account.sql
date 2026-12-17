-- V1: tabela de contas.
-- NUNCA editar depois de aplicada em outro ambiente: o Flyway compara o checksum e a aplicação não sobe.
-- Mudanças futuras vão em V2__..., V3__...

CREATE TABLE account (
    id       UUID           NOT NULL,
    balance  NUMERIC(19, 4) NOT NULL,
    currency CHAR(3)        NOT NULL,

    CONSTRAINT pk_account PRIMARY KEY (id),
    -- Mesma invariante do construtor do Money: o banco é a última linha de defesa.
    CONSTRAINT ck_account_balance_non_negative CHECK (balance >= 0),
    -- Formato ISO 4217 (3 letras maiúsculas). Não garante que a moeda exista: isso é papel do Currency.
    CONSTRAINT ck_account_currency_format CHECK (currency ~ '^[A-Z]{3}$')
);
