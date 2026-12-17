package com.ghorita.banking.application.port.out;

import com.ghorita.banking.domain.model.Account;

import java.util.Optional;
import java.util.UUID;

/**
 * Porta de saída: o que os casos de uso precisam para guardar e buscar contas.
 *
 * <p>Fica na {@code application} (quem precisa define o contrato) e é implementada em
 * {@code adapter.out}. A assinatura fala só a língua do domínio: nenhum tipo de JPA,
 * Spring ou SQL aparece aqui.
 */
public interface AccountRepository {

    /**
     * Grava uma conta NOVA, já criada pelo domínio ({@code Account.open}).
     * Falha se já existir conta com o mesmo id: nunca sobrescreve.
     */
    void add(Account account);

    /** Busca uma conta pelo id; vazio se não existir. */
    Optional<Account> findById(UUID accountId);
}
