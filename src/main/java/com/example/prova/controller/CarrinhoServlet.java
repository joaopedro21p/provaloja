package com.example.prova.controller;

import com.example.prova.model.Carrinho;
import com.example.prova.model.Produto;
import com.example.prova.dao.ProdutoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Optional;

@WebServlet("/carrinho")
public class CarrinhoServlet extends HttpServlet {

    private final ProdutoDAO produtos = new ProdutoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/carrinho.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        Carrinho carrinho = (Carrinho) session.getAttribute("carrinho");
        if (carrinho == null) {
            carrinho = new Carrinho();
            session.setAttribute("carrinho", carrinho);
        }

        String acao = request.getParameter("acao");
        if (acao == null) acao = "";
        Long id = lerId(request.getParameter("id"));
        String destino = "/carrinho";

        switch (acao) {
            case "adicionar" -> {
                if (id != null) {
                    Optional<Produto> produto = produtos.buscarPorId(id);
                    if (produto.isPresent()) {
                        carrinho.adicionar(produto.get());
                        session.setAttribute("mensagem", produto.get().getNome() + " adicionado ao carrinho.");
                    }
                }
                destino = "/produtos";
            }
            case "aumentar" -> {
                if (id != null) carrinho.alterarQuantidade(id, 1);
            }
            case "diminuir" -> {
                if (id != null) carrinho.alterarQuantidade(id, -1);
            }
            case "remover" -> {
                if (id != null) carrinho.remover(id);
            }
            case "limpar" -> carrinho.limpar();

            default -> { }
        }

        response.sendRedirect(request.getContextPath() + destino);
    }

    private Long lerId(String valor) {
        try {
            return Long.parseLong(valor);
        } catch (NumberFormatException e) {
            return null;
        }
    }
}