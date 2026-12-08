package com.example.prova.dao;

import com.example.prova.model.Usuario;
import com.example.prova.util.ConnectionFactory;
import com.example.prova.util.DaoException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Optional;

public class UsuarioDAO {

    public Optional<Usuario> autenticar(String email, String senha) {
        String sql = "SELECT id, nome, email, senha FROM usuario "
                + "WHERE LOWER(email) = LOWER(?) AND senha = ? AND ativo = TRUE";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, senha);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return Optional.of(new Usuario(
                            rs.getLong("id"),
                            rs.getString("nome"),
                            rs.getString("email"),
                            rs.getString("senha")));
                }
                return Optional.empty();
            }
        } catch (SQLException e) {
            throw new DaoException("Erro ao autenticar usuário", e);
        }
    }
}
