package com.example.prova.dao;

import com.example.prova.model.Carrinho;
import com.example.prova.model.ItemCarrinho;
import com.example.prova.model.Pedido;
import com.example.prova.model.Usuario;
import com.example.prova.util.ConnectionFactory;
import com.example.prova.util.DaoException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class PedidoDAO {

    /**
     * Grava o pedido e os itens em uma única transação.
     * Se qualquer passo falhar, faz rollback e lança DaoException.
     */
    public Pedido salvar(Usuario usuario, Carrinho carrinho) {
        String sqlPedido = "INSERT INTO pedido (usuario_id, total) VALUES (?, ?)";
        String sqlItem = "INSERT INTO pedido_item (pedido_id, produto_id, quantidade, preco_unitario) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con = ConnectionFactory.getConnection()) {
            try {
                con.setAutoCommit(false);

                Pedido pedido = new Pedido();
                pedido.setUsuarioId(usuario.getId());
                pedido.setTotal(carrinho.getTotal());

                try (PreparedStatement ps = con.prepareStatement(sqlPedido, new String[]{"id"})) {
                    ps.setLong(1, usuario.getId());
                    ps.setBigDecimal(2, carrinho.getTotal());
                    ps.executeUpdate();
                    try (ResultSet chaves = ps.getGeneratedKeys()) {
                        if (!chaves.next()) {
                            throw new SQLException("Pedido gravado sem id gerado");
                        }
                        pedido.setId(chaves.getLong(1));
                    }
                }

                try (PreparedStatement ps = con.prepareStatement(sqlItem)) {
                    for (ItemCarrinho item : carrinho.getItens()) {
                        ps.setLong(1, pedido.getId());
                        ps.setLong(2, item.getProduto().getId());
                        ps.setInt(3, item.getQuantidade());
                        ps.setBigDecimal(4, item.getProduto().getPreco());
                        ps.addBatch();
                    }
                    ps.executeBatch();
                }

                con.commit();
                return pedido;
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        } catch (SQLException e) {
            throw new DaoException("Erro ao gravar o pedido", e);
        }
    }

    public List<Pedido> listarPorUsuario(long usuarioId) {
        String sql = "SELECT p.id, p.data_hora, p.total, COALESCE(SUM(i.quantidade), 0) AS itens "
                + "FROM pedido p LEFT JOIN pedido_item i ON i.pedido_id = p.id "
                + "WHERE p.usuario_id = ? GROUP BY p.id, p.data_hora, p.total ORDER BY p.id DESC";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, usuarioId);
            try (ResultSet rs = ps.executeQuery()) {
                List<Pedido> lista = new ArrayList<>();
                while (rs.next()) {
                    Pedido p = new Pedido();
                    p.setId(rs.getLong("id"));
                    p.setUsuarioId(usuarioId);
                    p.setDataHora(rs.getTimestamp("data_hora"));
                    p.setTotal(rs.getBigDecimal("total"));
                    p.setQuantidadeItens(rs.getInt("itens"));
                    lista.add(p);
                }
                return lista;
            }
        } catch (SQLException e) {
            throw new DaoException("Erro ao listar pedidos", e);
        }
    }
}
