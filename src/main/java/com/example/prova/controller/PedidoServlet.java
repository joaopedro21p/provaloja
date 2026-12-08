package com.example.prova.controller;

import com.example.prova.dao.PedidoDAO;
import com.example.prova.model.Carrinho;
import com.example.prova.model.Pedido;
import com.example.prova.model.Usuario;
import com.example.prova.util.DaoException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/pedidos")
public class PedidoServlet extends HttpServlet {

    private final PedidoDAO dao = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Usuario usuario = (Usuario) request.getSession().getAttribute("usuarioLogado");
        request.setAttribute("pedidos", dao.listarPorUsuario(usuario.getId()));
        request.getRequestDispatcher("/WEB-INF/views/pedidos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
        Carrinho carrinho = (Carrinho) session.getAttribute("carrinho");

        if (carrinho == null || carrinho.isVazio()) {
            response.sendRedirect(request.getContextPath() + "/carrinho");
            return;
        }

        try {
            Pedido pedido = dao.salvar(usuario, carrinho);
            carrinho.limpar();
            session.setAttribute("mensagem", "Pedido #" + pedido.getId() + " confirmado com sucesso!");
            response.sendRedirect(request.getContextPath() + "/pedidos");
        } catch (DaoException e) {
            log("Falha ao gravar pedido", e);
            request.setAttribute("erro", "Não foi possível gravar o pedido. Seu carrinho foi preservado, tente novamente.");
            request.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(request, response);
        }
    }
}
