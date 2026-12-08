package com.example.prova.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.Map;

public class Carrinho implements Serializable {
    private final Map<Long, ItemCarrinho> itens = new LinkedHashMap<>();

    public void adicionar(Produto produto) {
        itens.computeIfAbsent(produto.getId(), id -> new ItemCarrinho(produto)).incrementar();
    }

    public void alterarQuantidade(long id, int delta) {
        ItemCarrinho item = itens.get(id);
        if (item == null) return;
        item.setQuantidade(item.getQuantidade() + delta);
        if (item.getQuantidade() <= 0) {
            itens.remove(id);
        }
    }

    public void remover(long id) { itens.remove(id); }

    public void limpar() { itens.clear(); }

    public Collection<ItemCarrinho> getItens() { return itens.values(); }

    public int getQuantidadeTotal() {
        return itens.values().stream().mapToInt(ItemCarrinho::getQuantidade).sum();
    }

    public BigDecimal getTotal() {
        return itens.values().stream()
                .map(ItemCarrinho::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public boolean isVazio() { return itens.isEmpty(); }
}