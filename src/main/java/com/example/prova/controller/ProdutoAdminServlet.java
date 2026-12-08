package com.example.prova.controller;

import com.example.prova.dao.ProdutoDAO;
import com.example.prova.model.Produto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.Optional;

@WebServlet("/admin/produtos")
public class ProdutoAdminServlet extends HttpServlet {

    private static final String VIEW_LISTA = "/WEB-INF/views/admin/produtos.jsp";
    private static final String VIEW_FORM = "/WEB-INF/views/admin/produto-form.jsp";

    private final ProdutoDAO dao = new ProdutoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String acao = request.getParameter("acao");
        if (acao == null) acao = "";

        switch (acao) {
            case "novo" -> {
                request.setAttribute("produto", new Produto());
                request.getRequestDispatcher(VIEW_FORM).forward(request, response);
            }
            case "editar" -> {
                Long id = lerId(request.getParameter("id"));
                Optional<Produto> produto = id == null ? Optional.empty() : dao.buscarPorId(id);
                if (produto.isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/admin/produtos");
                    return;
                }
                request.setAttribute("produto", produto.get());
                request.getRequestDispatcher(VIEW_FORM).forward(request, response);
            }
            default -> {
                request.setAttribute("produtos", dao.buscar(request.getParameter("busca")));
                request.getRequestDispatcher(VIEW_LISTA).forward(request, response);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String acao = request.getParameter("acao");
        if (acao == null) acao = "";

        switch (acao) {
            case "salvar" -> salvar(request, response);
            case "excluir" -> {
                Long id = lerId(request.getParameter("id"));
                if (id != null && dao.desativar(id)) {
                    request.getSession().setAttribute("mensagem", "Produto removido da loja.");
                }
                response.sendRedirect(request.getContextPath() + "/admin/produtos");
            }
            default -> response.sendRedirect(request.getContextPath() + "/admin/produtos");
        }
    }

    private void salvar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Produto produto = new Produto();
        produto.setId(lerId(request.getParameter("id")));
        produto.setNome(valor(request.getParameter("nome")));
        produto.setDescricao(valor(request.getParameter("descricao")));

        String erro = null;
        try {
            produto.setPreco(new BigDecimal(valor(request.getParameter("preco")).replace(',', '.')));
            if (produto.getPreco().signum() < 0) erro = "O preço não pode ser negativo.";
        } catch (NumberFormatException e) {
            erro = "Informe um preço válido.";
        }
        if (produto.getNome().isEmpty()) {
            erro = "Informe o nome do produto.";
        }

        if (erro != null) {
            request.setAttribute("erro", erro);
            request.setAttribute("produto", produto);
            request.getRequestDispatcher(VIEW_FORM).forward(request, response);
            return;
        }

        if (produto.getId() == null) {
            dao.inserir(produto);
            request.getSession().setAttribute("mensagem", "Produto cadastrado.");
        } else {
            dao.atualizar(produto);
            request.getSession().setAttribute("mensagem", "Produto atualizado.");
        }
        response.sendRedirect(request.getContextPath() + "/admin/produtos");
    }

    private String valor(String texto) {
        return texto == null ? "" : texto.trim();
    }

    private Long lerId(String valor) {
        try {
            return Long.parseLong(valor);
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
