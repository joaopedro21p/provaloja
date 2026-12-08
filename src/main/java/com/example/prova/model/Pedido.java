package com.example.prova.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

public class Pedido implements Serializable {
    private Long id;
    private Long usuarioId;
    private Date dataHora;
    private BigDecimal total;
    private int quantidadeItens;

    public Pedido() { }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getUsuarioId() { return usuarioId; }
    public void setUsuarioId(Long usuarioId) { this.usuarioId = usuarioId; }

    public Date getDataHora() { return dataHora; }
    public void setDataHora(Date dataHora) { this.dataHora = dataHora; }

    public BigDecimal getTotal() { return total; }
    public void setTotal(BigDecimal total) { this.total = total; }

    public int getQuantidadeItens() { return quantidadeItens; }
    public void setQuantidadeItens(int quantidadeItens) { this.quantidadeItens = quantidadeItens; }
}
