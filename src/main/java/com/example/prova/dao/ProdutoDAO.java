package com.example.prova.dao;

import com.example.prova.model.Produto;
import com.example.prova.util.ConnectionFactory;
import com.example.prova.util.DaoException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class ProdutoDAO {

    private static final String COLUNAS = "id, nome, descricao, preco";

    public List<Produto> listarTodos() {
        String sql = "SELECT " + COLUNAS + " FROM produto WHERE ativo = TRUE ORDER BY nome";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return mapear(rs);
        } catch (SQLException e) {
            throw new DaoException("Erro ao listar produtos", e);
        }
    }

    public List<Produto> buscar(String termo) {
        if (termo == null || termo.isBlank()) {
            return listarTodos();
        }
        String sql = "SELECT " + COLUNAS + " FROM produto WHERE ativo = TRUE "
                + "AND (LOWER(nome) LIKE ? OR LOWER(descricao) LIKE ?) ORDER BY nome";
        String filtro = "%" + termo.trim().toLowerCase() + "%";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, filtro);
            ps.setString(2, filtro);
            try (ResultSet rs = ps.executeQuery()) {
                return mapear(rs);
            }
        } catch (SQLException e) {
            throw new DaoException("Erro ao buscar produtos", e);
        }
    }

    public Optional<Produto> buscarPorId(long id) {
        String sql = "SELECT " + COLUNAS + " FROM produto WHERE id = ? AND ativo = TRUE";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                List<Produto> lista = mapear(rs);
                return lista.isEmpty() ? Optional.empty() : Optional.of(lista.get(0));
            }
        } catch (SQLException e) {
            throw new DaoException("Erro ao buscar produto " + id, e);
        }
    }

    public void inserir(Produto produto) {
        String sql = "INSERT INTO produto (nome, descricao, preco, ativo) VALUES (?, ?, ?, TRUE)";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, new String[]{"id"})) {
            ps.setString(1, produto.getNome());
            ps.setString(2, produto.getDescricao());
            ps.setBigDecimal(3, produto.getPreco());
            ps.executeUpdate();
            try (ResultSet chaves = ps.getGeneratedKeys()) {
                if (chaves.next()) {
                    produto.setId(chaves.getLong(1));
                }
            }
        } catch (SQLException e) {
            throw new DaoException("Erro ao inserir produto", e);
        }
    }

    public boolean atualizar(Produto produto) {
        String sql = "UPDATE produto SET nome = ?, descricao = ?, preco = ? WHERE id = ? AND ativo = TRUE";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, produto.getNome());
            ps.setString(2, produto.getDescricao());
            ps.setBigDecimal(3, produto.getPreco());
            ps.setLong(4, produto.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new DaoException("Erro ao atualizar produto", e);
        }
    }

    /** Exclusão lógica: o produto pode estar em pedidos antigos (chave estrangeira). */
    public boolean desativar(long id) {
        String sql = "UPDATE produto SET ativo = FALSE WHERE id = ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new DaoException("Erro ao desativar produto", e);
        }
    }

    private List<Produto> mapear(ResultSet rs) throws SQLException {
        List<Produto> lista = new ArrayList<>();
        while (rs.next()) {
            lista.add(new Produto(
                    rs.getLong("id"),
                    rs.getString("nome"),
                    rs.getString("descricao"),
                    rs.getBigDecimal("preco")));
        }
        return lista;
    }
}
